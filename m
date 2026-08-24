From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krr: 1.7.1 -> 1.28.0
Date: Mon, 24 Aug 2026 01:05:55 +0000
Message-ID: <502031.rc3840108131@nixpkgs.nixlore.dev>
In-Reply-To: <502031.rc3643352862@nixpkgs.nixlore.dev>
References: <502031@nixpkgs.nixlore.dev> <502031.rc3643352862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502031#discussion_r3840108131
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krr/package.nix b/pkgs/by-name/kr/krr/package.nix
> @@ -1,52 +1,87 @@
>  {
>    lib,
> -  python3,
> +  python313Packages,

KRR 1.28 still depends on Pydantic v1, which doesn't support Python 3.14. I've linked the open KRR migration PR (robusta-dev/krr#512) and Pydantic's compatibility notice (pydantic/pydantic#12263) next to the override.
