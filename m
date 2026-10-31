From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin-lsp: init at 262.4739.0
Date: Sat, 31 Oct 2026 16:16:45 +0000
Message-ID: <514623.rc4432386100@nixpkgs.nixlore.dev>
In-Reply-To: <514623.patch.896a27a93bf8@nixpkgs.nixlore.dev>
References: <514623@nixpkgs.nixlore.dev> <514623.patch.896a27a93bf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514623#discussion_r4432386100
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kotlin-lsp/package.nix b/pkgs/by-name/ko/kotlin-lsp/package.nix

Nit: This could be simplified to an attrset of `${system} = { name = "..."; hash = "..."; };`. `version` can simply be taken from `finalAttrs` if you move the `let` bindings inside the lambda body.

This would also allow putting the resolved srcs in passthru to make it easier to update cross-platform. 

x86 darwin could be dropped.
