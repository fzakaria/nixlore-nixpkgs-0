From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scilab-bin: 6.1.1 -> 2027.0.0
Date: Mon, 19 Oct 2026 20:35:52 +0000
Message-ID: <572560.rc4318592638@nixpkgs.nixlore.dev>
In-Reply-To: <572560.rc4302899582@nixpkgs.nixlore.dev>
References: <572560@nixpkgs.nixlore.dev> <572560.rc4302899582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572560#discussion_r4318592638
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scilab-bin/package.nix b/pkgs/by-name/sc/scilab-bin/package.nix
> @@ -119,7 +162,25 @@ let
> [...]
> +      done
> +    '';
> +
> +    # A small version test for scilab
> +    passthru.tests.version = testers.testVersion {
> +      package = finalAttrs.finalPackage;
> +      command = "scilab -version";
> +    };

You are correct. That was a smart idea. I forced me to define the launch script dependencies.
