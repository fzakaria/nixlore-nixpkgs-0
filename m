From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] music-assistant: 2.8.7 -> 2.9.4
Date: Sun, 14 Jun 2026 02:56:43 +0000
Message-ID: <523179.rc3408930304@nixpkgs.nixlore.dev>
In-Reply-To: <523179.rc3408598138@nixpkgs.nixlore.dev>
References: <523179@nixpkgs.nixlore.dev> <523179.rc3408598138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523179#discussion_r3408930304
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nnaudio/default.nix b/pkgs/development/python-modules/nnaudio/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  pname = "nnaudio";
> +  version = "0.3.4";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "KinWaiCheuk";
> +    repo = "nnAudio";
> +    rev = "e77d9f874cf37b273f44f68aefbd32fb0b979912";

I've instead asked that nnAudio2 can tag their releases.
