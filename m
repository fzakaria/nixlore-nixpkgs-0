From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Thu, 29 Jan 2026 08:00:58 +0000
Message-ID: <458083.rc2740408733@nixpkgs.nixlore.dev>
In-Reply-To: <458083.patch.f184341c7712@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev> <458083.patch.f184341c7712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#discussion_r2740408733
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
> @@ -1,70 +1,237 @@
> [...]
> +      fi
> +    done
> +
> +    # Only install templates that should appear in "Create New" menu (not localized defaults)
> +    mkdir -p $out/share/templates
> +    cp $out/lib/tuxguitar/share/templates/template-1.tg $out/share/templates/
> +    cp $out/lib/tuxguitar/share/templates/template-2.tg $out/share/templates/
> +    cp $out/lib/tuxguitar/share/templates/templates.xml $out/share/templates/

I don't understand this part TBH. Do you mean that `tuxguitar` is looking for these templates in `$out/share/templates` and not `$out/lib/tuxguitar/share/templates`?
