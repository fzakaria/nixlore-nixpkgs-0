From: "n0pl4c3" <n0pl4c3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ankiAddons.advanced-browser: init at 4.4
Date: Mon, 29 Dec 2025 11:23:41 +0000
Message-ID: <474888.rc2650762571@nixpkgs.nixlore.dev>
In-Reply-To: <474888.rc2649973166@nixpkgs.nixlore.dev>
References: <474888@nixpkgs.nixlore.dev> <474888.rc2649973166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474888#discussion_r2650762571
X-GitHub-Login: n0pl4c3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/addons/advanced-browser/default.nix b/pkgs/by-name/an/anki/addons/advanced-browser/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  meta = {
> +    description = "Advanced Browser is an Anki add-on that adds more features to the browser. It allows you to add a variety of new, sortable columns to the card browser.";
> +    longDescription = ''
> +      A general overview of the functionality can be found [here](https://ankiweb.net/shared/info/874215009).
> +      The options to configure this add-on can be found [here](https://github.com/AnKing-VIP/advanced-browser/blob/v${finalAttrs.version}/advancedbrowser/config.md).
> +    '';
> +    homepage = "https://ankiweb.net/shared/info/874215009";
> +    license = lib.licenses.gpl3;

I see, thanks a lot for reviewing, also very helpful to avoid some mistakes for the other Anki Addons I have in mind.
Applied all suggestions, from what I can get from he contributing guidelines and looking at other PRs it seems it's best practice to squash changes into the original commit, so hope the way I did it is fine.
