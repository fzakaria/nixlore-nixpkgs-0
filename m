From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eid-mw: 5.1.23 -> 5.1.25
Date: Mon, 27 Oct 2025 21:36:31 +0000
Message-ID: <456283.rc2467146096@nixpkgs.nixlore.dev>
In-Reply-To: <456283.patch.844754e64327@nixpkgs.nixlore.dev>
References: <456283@nixpkgs.nixlore.dev> <456283.patch.844754e64327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456283#discussion_r2467146096
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eid-mw/package.nix b/pkgs/by-name/ei/eid-mw/package.nix
> @@ -23,13 +23,13 @@
> [...]
>    # NOTE: Don't just blindly update to the latest version/tag. Releases are always for a specific OS.
> -  version = "5.1.23";
> +  version = "5.1.25";
>  
>    src = fetchFromGitHub {
>      owner = "Fedict";
>      repo = "eid-mw";
>      rev = "v${version}";

For next time:

```suggestion
    tag = "v${version}";
```
