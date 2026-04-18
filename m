From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init of AnkiPA addon for Anki as nixpkg + added self as maintainer.
Date: Sat, 18 Apr 2026 10:49:24 +0000
Message-ID: <510985.rc3105026115@nixpkgs.nixlore.dev>
In-Reply-To: <510985.patch.7afd8fbfa8e2@nixpkgs.nixlore.dev>
References: <510985@nixpkgs.nixlore.dev> <510985.patch.7afd8fbfa8e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510985#discussion_r3105026115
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

the source lacks any license information, so it's unfree
```suggestion
    license = lib.licenses.unfree;
```
do not change until warleysr/ankipa#20 is resolved
