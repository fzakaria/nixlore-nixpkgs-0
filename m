From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.128.0 -> 0.130.0
Date: Fri, 08 May 2026 21:42:20 +0000
Message-ID: <517953.rc3211519652@nixpkgs.nixlore.dev>
In-Reply-To: <517953.patch.569c783e73ef@nixpkgs.nixlore.dev>
References: <517953@nixpkgs.nixlore.dev> <517953.patch.569c783e73ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517953#discussion_r3211519652
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix

Let's switch to lto = thin here. Halves build time for me on darwin.
