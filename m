From: "yet-another-npc" <yet-another-npc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinpog: init at 1.0
Date: Sun, 31 May 2026 06:48:55 +0000
Message-ID: <522991.rc3329826419@nixpkgs.nixlore.dev>
In-Reply-To: <522991.rc3326781438@nixpkgs.nixlore.dev>
References: <522991@nixpkgs.nixlore.dev> <522991.rc3326781438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522991#discussion_r3329826419
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pinpog/package.nix b/pkgs/by-name/pi/pinpog/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "pinpog";
> +  version = "1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "tsoding";
> +    repo = "pinpog";
> +    rev = "${finalAttrs.version}";

Done
