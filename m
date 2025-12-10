From: "maikelthedev" <maikelthedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Can't_type_accented_characters_(=C3=A1=C3=A9=C3=AD=C3=A3?= =?utf-8?q?=C3=B5=C3=B1...)_on_some_GTK_apps?=
Date: Wed, 10 Dec 2025 16:15:43 +0000
Message-ID: <464473.c3637872732@nixpkgs.nixlore.dev>
In-Reply-To: <464473@nixpkgs.nixlore.dev>
References: <464473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464473#issuecomment-3637872732
X-GitHub-Login: maikelthedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding ibus did fix the issue.
> 
> i18n.inputMethod = {
>   enable = true;
>   type = "ibus";
> };
> 
> Apparently, this was introduced in GTK 4.19.2 and was explicitly mentioned in the [changelog](https://gitlab.gnome.org/GNOME/gtk/-/commit/40fdcc688fd86b21cf10f6f1898217719de7c6dc#9f621eb5fd3bcb2fa5c7bd228c9b1ad42edc46c8), as far as I can tell.
> 
> [#440720](https://github.com/NixOS/nixpkgs/pull/440720) upgraded GTK4 from 4.18 to 4.20, which triggered this issue.
> 
> I personally think either this should be mentioned in the 25.11 changelog, in the GNOME update section; or have the GNOME module automatically enable ibus.

I was going crazy with Gajim and Dino not taking áéíóú but yes ñ specially since in the Spanish keyboard you can type ~ with just AltGr+ñ it was **insanity** on the terminal to navigate folders. It was any key made of composable characters. Thank you very much.
