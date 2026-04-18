From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init of AnkiPA addon for Anki as nixpkg + added self as maintainer.
Date: Sat, 18 Apr 2026 16:29:18 +0000
Message-ID: <510985.rc3105476727@nixpkgs.nixlore.dev>
In-Reply-To: <510985.rc3105026115@nixpkgs.nixlore.dev>
References: <510985@nixpkgs.nixlore.dev> <510985.rc3105026115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510985#discussion_r3105476727
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/addons/ankipa/default.nix b/pkgs/by-name/an/anki/addons/ankipa/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  patches = [ ./remove-new-languages-check.patch ];
> +  passthru.updateScript = nix-update-script { };
> +  meta = {
> +    description = ''
> +      Lets you record your own pronounciation of a word or phrase and get it rated by Azure Pronounciation Assessment.
> +    '';
> +    homepage = "https://github.com/warleysr/ankipa";
> +    license = lib.licenses.gpl3Plus;

yes, but you fetch the source directly from the author, not from AnkiWeb, which means _their_ terms don't apply to the copy that's _not theirs_
