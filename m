From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Fri, 30 Jan 2026 02:22:01 +0000
Message-ID: <458083.rc2744337055@nixpkgs.nixlore.dev>
In-Reply-To: <458083.rc2740408733@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev> <458083.rc2740408733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#discussion_r2744337055
X-GitHub-Login: mio-aotearoa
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

this handles https://github.com/helge17/tuxguitar/issues/961 I will add a link to the issue
