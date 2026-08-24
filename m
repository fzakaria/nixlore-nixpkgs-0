From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] umple: 1.37.0 -> 1.37.1, tweak update script
Date: Mon, 24 Aug 2026 21:14:16 +0000
Message-ID: <553747.rc3847527453@nixpkgs.nixlore.dev>
In-Reply-To: <553747.patch.39dc0f9c92f4@nixpkgs.nixlore.dev>
References: <553747@nixpkgs.nixlore.dev> <553747.patch.39dc0f9c92f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553747#discussion_r3847527453
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umple/versions.json b/pkgs/by-name/um/umple/versions.json
> @@ -1,12 +1,11 @@
> [...]
> +    "longVersion": "1.37.1.8673.860b8c752",
> +    "revision": "860b8c752",
> +    "commitCount": "8673"
>    },
>    "umpleJar": {
> -    "url": "https://github.com/umple/umple/releases/download/v1.37.0/umple-1.37.0.8542.3a8c87689.jar",
> -    "hash": "sha256-pBHHbURbe7B5A11tShvHGlSO4XMJPcdM7Iy+ph3PxAE="
> +    "url": "https://github.com/umple/umple/releases/download/v1.37.1/umple-1.37.1.8672.ffc0b7ae3.jar",

is the mismatch between this url and the `longVersion` above expected?
