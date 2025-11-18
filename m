From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ankiAddons.ajt-card-management: init at 25.10.14.0
Date: Tue, 18 Nov 2025 03:34:40 +0000
Message-ID: <459939.rc2536188038@nixpkgs.nixlore.dev>
In-Reply-To: <459939.patch.6369ee705f53@nixpkgs.nixlore.dev>
References: <459939@nixpkgs.nixlore.dev> <459939.patch.6369ee705f53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459939#discussion_r2536188038
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/addons/ajt-card-management/default.nix b/pkgs/by-name/an/anki/addons/ajt-card-management/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  meta = {
> +    description = ''
> +      Reset, Learn, and Grade cards from the Anki Browser
> +
> +      This addon adds new buttons to the card browser.
> +      - The Learn now button immediately puts selected new cards in the learning queue.
> +      - The Grade now button lets you grade selected cards without opening Reviewer.
> +      - The Reset selected cards button lets you delete scheduling and learning information from selected cards.

Move this to `longDescription`.
