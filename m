From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxslim: uses hatchling, not setuptools
Date: Sun, 08 Mar 2026 23:48:16 +0000
Message-ID: <498053.rc2902622351@nixpkgs.nixlore.dev>
In-Reply-To: <498053.rc2902598350@nixpkgs.nixlore.dev>
References: <498053@nixpkgs.nixlore.dev> <498053.rc2902598350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498053#discussion_r2902622351
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onnxslim/default.nix b/pkgs/development/python-modules/onnxslim/default.nix
> @@ -13,15 +13,15 @@
> [...]
>    version = "0.1.82";
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "inisis";
>      repo = "OnnxSlim";
> -    tag = "v${version}";
> +    tag = "v${finalAttrs.version}";

Oh, did I sleep for too long? Too bad. Ok then, if this is the current status-quo :D
