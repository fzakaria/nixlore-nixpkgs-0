From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_13_2: init at 13.2.0
Date: Tue, 10 Mar 2026 15:09:39 +0000
Message-ID: <498523.rc2912467655@nixpkgs.nixlore.dev>
In-Reply-To: <498523.patch.cfa1f3da48ac@nixpkgs.nixlore.dev>
References: <498523@nixpkgs.nixlore.dev> <498523.patch.cfa1f3da48ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498523#discussion_r2912467655
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.2.0.json b/pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.2.0.json
> @@ -0,0 +1,1122 @@
> [...]
> +        "windows-x86_64": {
> +            "relative_path": "visual_studio_integration/windows-x86_64/visual_studio_integration-windows-x86_64-13.2.20-archive.zip",
> +            "sha256": "82cdd1ed4e3b7924b25cf8831d26e48e0e94c8d7a03b54d7fcf2844b20924ef1",
> +            "md5": "f9da4c80424d76ff5c97d13f632778ff",
> +            "size": "1262829"
> +        }
> +    }
> +}

IIRC you need to add a new line at the end or the repo’s formatter/linter get upset
