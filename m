From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral: 2.13.0 -> 3.0.1
Date: Sat, 21 Nov 2026 18:45:05 +0000
Message-ID: <590890.rc4654359988@nixpkgs.nixlore.dev>
In-Reply-To: <590890.r6007271585@nixpkgs.nixlore.dev>
References: <590890@nixpkgs.nixlore.dev> <590890.r6007271585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590890#discussion_r4654359988
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
> @@ -16,7 +16,25 @@
> [...]
> +      environment.LIBRARY_FOLDER = "/var/lib/aurral-music";
> +    };
> +  }
> +  ```
> +
> +  The module creates the library folder and grants Aurral access to it.
> +  `LIBRARY_FOLDER` replaces the deprecated `DOWNLOAD_FOLDER`.
> +  The module still supports `DOWNLOAD_FOLDER`.

Then no need to mention it IMO. We can deal with migration if / when they stop support for the old variable.
