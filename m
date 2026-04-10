From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zinit: refactor to allow darwin builds
Date: Fri, 10 Apr 2026 16:19:01 +0000
Message-ID: <505658.rc3065474659@nixpkgs.nixlore.dev>
In-Reply-To: <505658.patch.2506b044feed@nixpkgs.nixlore.dev>
References: <505658@nixpkgs.nixlore.dev> <505658.patch.2506b044feed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505658#discussion_r3065474659
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zinit/package.nix b/pkgs/by-name/zi/zinit/package.nix
> @@ -41,6 +45,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      mkdir -p ${placeholder "man"}/share/man/man{1..9}

```suggestion
```
installManPage does that automatically.
