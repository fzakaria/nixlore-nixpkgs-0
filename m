From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vllm: fix CPU build with upstream oneDNN patches
Date: Fri, 10 Oct 2025 08:33:06 +0000
Message-ID: <450369.rc2418927700@nixpkgs.nixlore.dev>
In-Reply-To: <450369@nixpkgs.nixlore.dev>
References: <450369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450369#discussion_r2418927700
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -443,7 +453,6 @@ buildPythonPackage rec {
>      (lib.cmakeFeature "CUTLASS_ENABLE_CUBLAS" "ON")
>    ]
>    ++ lib.optionals cpuSupport [
> -    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_ONEDNN" "${lib.getDev oneDNN}")
>    ];

```suggestion
```
