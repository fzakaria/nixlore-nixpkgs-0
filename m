From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macvim: 179 -> 181
Date: Thu, 23 Oct 2025 11:49:50 +0000
Message-ID: <454837.rc2454859675@nixpkgs.nixlore.dev>
In-Reply-To: <454837.patch.f20cb87b0a86@nixpkgs.nixlore.dev>
References: <454837@nixpkgs.nixlore.dev> <454837.patch.f20cb87b0a86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454837#discussion_r2454859675
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/macvim.nix b/pkgs/applications/editors/vim/macvim.nix
> @@ -35,21 +40,22 @@ in
> [...]
>  
> -  version = "179";
> +  version = "181";
>  
>    src = fetchFromGitHub {
>      owner = "macvim-dev";
>      repo = "macvim";
>      rev = "release-${finalAttrs.version}";

```suggestion
    tag = "release-${finalAttrs.version}";
```
