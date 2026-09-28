From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Mon, 28 Sep 2026 07:01:55 +0000
Message-ID: <505237.rc4119397217@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.c4f9378dac77@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.c4f9378dac77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4119397217
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdformat/package.nix b/pkgs/by-name/sd/sdformat/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +}:
> +stdenv.mkDerivation (
> +  finalAttrs:
> +  let
> +    versionPrefix = "sdformat${lib.versions.major finalAttrs.version}";
> +  in
> +  {
> +    pname = "sdformat";

I could swear there was either an existing sdformat PR or that sdformat was merged but I can't find it?
