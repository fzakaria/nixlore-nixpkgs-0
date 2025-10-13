From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {tango-idl, tango-cpp, tango-database, jive}: init
Date: Mon, 13 Oct 2025 18:04:34 +0000
Message-ID: <435928.rc2427000245@nixpkgs.nixlore.dev>
In-Reply-To: <435928.patch.a8232d04bb65@nixpkgs.nixlore.dev>
References: <435928@nixpkgs.nixlore.dev> <435928.patch.a8232d04bb65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435928#discussion_r2427000245
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tango-cpp/package.nix b/pkgs/by-name/ta/tango-cpp/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  meta = {
> +    description = "Tango Distributed Control System - C++ library";
> +    homepage = "https://gitlab.com/tango-controls/cppTango";
> +    license = lib.licenses.lgpl3;
> +    platforms = lib.platforms.linux;
> +    maintainers = [ lib.maintainers.gilice ];
> +    sourceProvenance = [ lib.sourceTypes.fromSource ];

That is the default which we don't need to repeat.
