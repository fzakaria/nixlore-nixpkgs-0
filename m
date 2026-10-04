From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retoc: init at 0.1.5
Date: Sun, 04 Oct 2026 05:31:15 +0000
Message-ID: <513969.rc4176278028@nixpkgs.nixlore.dev>
In-Reply-To: <513969.rc3157894033@nixpkgs.nixlore.dev>
References: <513969@nixpkgs.nixlore.dev> <513969.rc3157894033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513969#discussion_r4176278028
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/retoc/package.nix b/pkgs/by-name/re/retoc/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-rpDBDViype47oIPfTwlsjRlF9rLDIu3NSGGV46YP8jQ=";
> +  };
> +
> +  cargoHash = "sha256-jevIk0XXQbGMA8M94tti8UuXlpcjagpcPCB7PXKewLE=";
> +
> +  oodleLib = fetchurl {
> +    url = "https://github.com/WorkingRobot/OodleUE/raw/refs/heads/main/Engine/Source/Programs/Shared/EpicGames.Oodle/Sdk/2.9.10/linux/lib/liboo2corelinux64.so.9";

The Oodle download is pinned to commit `a4c95b32ab07c3f35dce7e7c52b0f8cbfd3a7765` with its fixed content hash. The hosted [worker build](https://github.com/caniko/nixpkgs-review-gha/actions/runs/37175833460) passed for PR revision `6e014416b461d4ca2bfc0355cb6df56a38fa7f62`; its checksummed report records `retoc` built with no failed packages.
