From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests.eval: init
Date: Fri, 08 May 2026 11:26:42 +0000
Message-ID: <477760.rc3208330691@nixpkgs.nixlore.dev>
In-Reply-To: <477760.rc3208053536@nixpkgs.nixlore.dev>
References: <477760@nixpkgs.nixlore.dev> <477760.rc3208053536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477760#discussion_r3208330691
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/eval/python-overriding.nix b/pkgs/test/eval/python-overriding.nix
> @@ -0,0 +1,112 @@
> +{
> +  pkgs ? import <nixpkgs> { },
> +  lib ? import <nixpkgs/lib>,

I worked around this in #512469 with `pkgs ? { },`
One can run the file by specifying `--arg pkg "import <nixpkgs> { }"`
