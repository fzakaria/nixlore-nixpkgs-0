From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] treewide: move NIX_LDFLAGS into env for structuredAttrs (l-o)
Date: Sun, 01 Feb 2026 22:01:35 +0000
Message-ID: <486055.rc2752026700@nixpkgs.nixlore.dev>
In-Reply-To: <486055.patch.89e57280924a@nixpkgs.nixlore.dev>
References: <486055@nixpkgs.nixlore.dev> <486055.patch.89e57280924a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486055#discussion_r2752026700
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fpc/lazarus.nix b/pkgs/development/compilers/fpc/lazarus.nix

Caught be CI :eyes: 

```suggestion
  pname = "lazarus-${env.LCL_PLATFORM}";
```
