From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons.fsrs4anki-helper: init at 24.06.3-unstable-2025-01-28
Date: Tue, 18 Nov 2025 06:08:54 +0000
Message-ID: <458360.rc2536443205@nixpkgs.nixlore.dev>
In-Reply-To: <458360.rc2536176054@nixpkgs.nixlore.dev>
References: <458360@nixpkgs.nixlore.dev> <458360.rc2536176054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458360#discussion_r2536443205
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/addons/fsrs4anki-helper/default.nix b/pkgs/by-name/an/anki/addons/fsrs4anki-helper/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    owner = "open-spaced-repetition";
> +    repo = "fsrs4anki-helper";
> +    rev = "2bd5fb0816885990e73a7e95bf07690c2e47c368";
> +    hash = "sha256-Vu99QaMb++Umke6ANC83EGPQJSa3rnGCnhBVP/zm7V8=";
> +    fetchSubmodules = true;
> +  };
> +
> +  passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };

I don't remember, but I thought it was necessary at the time. We can remove it since [tags](https://github.com/open-spaced-repetition/fsrs4anki-helper/tags) aren't prefixed by anything.
