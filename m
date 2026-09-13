From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alan_2: fix build error with gcc 15
Date: Sun, 13 Sep 2026 17:23:41 +0000
Message-ID: <561889.rc4000301747@nixpkgs.nixlore.dev>
In-Reply-To: <561889.patch.96b444c885c6@nixpkgs.nixlore.dev>
References: <561889@nixpkgs.nixlore.dev> <561889.patch.96b444c885c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561889#discussion_r4000301747
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alan_2/package.nix b/pkgs/by-name/al/alan_2/package.nix
> @@ -11,7 +11,7 @@ stdenv.mkDerivation {
>    src = fetchFromGitHub {
>      owner = "alan-if";
>      repo = "alan";
> -    rev = "71f23ec79f7f5d66aa5ae9fd3f9b8dae41a89f15";
> +    tag = "71f23ec79f7f5d66aa5ae9fd3f9b8dae41a89f15";

not a tag, if you empty the hash this will fail
