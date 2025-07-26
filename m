From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.84.3 -> 1.86.2
Date: Sat, 26 Jul 2025 09:38:43 +0000
Message-ID: <428442.rc2232825857@nixpkgs.nixlore.dev>
In-Reply-To: <428442.patch.bac913fc8b61@nixpkgs.nixlore.dev>
References: <428442@nixpkgs.nixlore.dev> <428442.patch.bac913fc8b61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428442#discussion_r2232825857
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
> @@ -38,10 +38,10 @@ buildGoModule {
>      owner = "tailscale";
>      repo = "tailscale";
>      rev = "v${version}";

Perhaps we can take the opportunity to update that ?
```suggestion
    tag = "v${version}";
```
