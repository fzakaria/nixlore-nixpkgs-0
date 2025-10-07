From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nail-parquet: init at 1.6.5
Date: Tue, 07 Oct 2025 04:48:52 +0000
Message-ID: <449066.rc2409341973@nixpkgs.nixlore.dev>
In-Reply-To: <449066.rc2409262903@nixpkgs.nixlore.dev>
References: <449066@nixpkgs.nixlore.dev> <449066.rc2409262903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449066#discussion_r2409341973
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nail-parquet/package.nix b/pkgs/by-name/na/nail-parquet/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    owner = "Vitruves";
> +    repo = "nail-parquet";
> +    tag = "v${version}";
> +    hash = "sha256-CPiOeaESerQj+nV0hQIGv06/MFP8s7p9olpmhnWpAAg=";
> +  };
> +
> +  cargoHash = "sha256-x4BJZcQkisw9hA/TBzSSdkxh7oUNL0OD3H/v67otYj8=";
> +

I'm on Linux, and it failed to build without one

and so did Nixpkgs-review CI: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/18301458380/job/52112641420#step:6:1399
