From: "karaolidis" <karaolidis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whisparr_2: 2.0.0.2151 -> 2.2.0-develop.404, build from source
Date: Mon, 02 Nov 2026 18:26:08 +0000
Message-ID: <580770.rc4446165445@nixpkgs.nixlore.dev>
In-Reply-To: <580770.rc4443374906@nixpkgs.nixlore.dev>
References: <580770@nixpkgs.nixlore.dev> <580770.rc4443374906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580770#discussion_r4446165445
X-GitHub-Login: karaolidis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisparr_2/package.nix b/pkgs/by-name/wh/whisparr_2/package.nix
> @@ -1,97 +1,189 @@
>  {
> +  buildDotnetModule,
> +  dotnetCorePackages,
> +  fetchFromGitHub,
> +  fetchYarnDeps,
> +  ffmpeg-headless,

Fair enough. I'll admit I was cargo-culting too :D
I saw withFFmpeg on sonarr/radarr and assumed it was there for a reason.
LGTM :)
