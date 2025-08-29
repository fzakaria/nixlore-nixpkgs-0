From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fyne: 1.26.1 -> 1.6.2
Date: Fri, 29 Aug 2025 14:36:25 +0000
Message-ID: <435955.rc2310352770@nixpkgs.nixlore.dev>
In-Reply-To: <435955.rc2301399494@nixpkgs.nixlore.dev>
References: <435955@nixpkgs.nixlore.dev> <435955.rc2301399494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435955#discussion_r2310352770
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fy/fyne/package.nix b/pkgs/by-name/fy/fyne/package.nix
> @@ -15,16 +15,16 @@
>  
>  buildGoModule rec {
>    pname = "fyne";
> -  version = "1.26.1";
> +  version = "1.6.2";

The `fyne` command, which this package contains, was formerly released and versioned along with the library. That release cadence is in the 2.x series. Then they created the tools repo, and the command was migrated into it. It has its own numbering scheme.

That scheme seems a little bit all over the place so far.

For example, the 1.26.1 was released after 1.6.1 was released, so it seems unlikely that it was a typo. I wonder if it wasn't a mistake of some automated release script that had intended 1.6.2 at that time, but failed at its job. And now they have gone back to continuing the 1.6 series with this release.
