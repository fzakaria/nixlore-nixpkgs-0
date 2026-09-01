From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ankiAddons.jisho-kanji-stroke-order: init at 1.1.3
Date: Tue, 01 Sep 2026 17:47:58 +0000
Message-ID: <544612.rc3906812942@nixpkgs.nixlore.dev>
In-Reply-To: <544612.patch.8dcfb82e75cc@nixpkgs.nixlore.dev>
References: <544612@nixpkgs.nixlore.dev> <544612.patch.8dcfb82e75cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544612#discussion_r3906812942
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/addons/jisho-kanji-stroke-order/default.nix b/pkgs/by-name/an/anki/addons/jisho-kanji-stroke-order/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "soleuniverse101";
> +    repo = "anki-jisho-strokes";
> +    rev = "23b09d2e9b79e533f33915c8a7c37b492be9bbb8";
> +    hash = "sha256-LTQpVKzWEfZi4npD4Nj9by/SV5aiARBnXgONamTPriE=";
> +  };
> +
> +  kanjivg = fetchFromGitHub {

Thinking about it more, I think this should be it's own package using stdenvNoCC. You can also use the `r20260714` tag instead of a specific revision.
