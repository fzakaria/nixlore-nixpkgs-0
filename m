From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] onnxruntime: 1.22.2 -> 1.23.1
Date: Fri, 16 Jan 2026 13:59:30 +0000
Message-ID: <450587.rc2698625987@nixpkgs.nixlore.dev>
In-Reply-To: <450587.rc2698215974@nixpkgs.nixlore.dev>
References: <450587@nixpkgs.nixlore.dev> <450587.rc2698215974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450587#discussion_r2698625987
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
> @@ -14,13 +15,12 @@
> [...]
> -  perl,
>    pkg-config,
>    python3Packages,
>    removeReferencesTo,
>    re2,
>    zlib,
> -  protobuf,
> +  protobuf_21,

I would apply it directly in the protobuf package unconditionally (for all major versions >= 30), and have a comment linking to the issue, and mentioning onnxruntime with cudaSupport.
