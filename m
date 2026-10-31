From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin-lsp: init at 262.4739.0
Date: Sat, 31 Oct 2026 16:24:13 +0000
Message-ID: <514623.rc4432409281@nixpkgs.nixlore.dev>
In-Reply-To: <514623.patch.896a27a93bf8@nixpkgs.nixlore.dev>
References: <514623@nixpkgs.nixlore.dev> <514623.patch.896a27a93bf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514623#discussion_r4432409281
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kotlin-lsp/package.nix b/pkgs/by-name/ko/kotlin-lsp/package.nix

It'd be better to list the supported download platforms directly. It's also possible to DRY and `lib.attrNames` on the platform to source mapping!
