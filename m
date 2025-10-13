From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {tango-idl, tango-cpp, tango-database, jive}: init
Date: Mon, 13 Oct 2025 18:05:26 +0000
Message-ID: <435928.rc2427001657@nixpkgs.nixlore.dev>
In-Reply-To: <435928.patch.1b23d3eddfb4@nixpkgs.nixlore.dev>
References: <435928@nixpkgs.nixlore.dev> <435928.patch.1b23d3eddfb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435928#discussion_r2427001657
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tango-database/package.nix b/pkgs/by-name/ta/tango-database/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  meta = {
> +    description = "Tango distributed control system - database server";
> +    homepage = "https://gitlab.com/tango-controls/TangoDatabase";
> +    license = lib.licenses.gpl3;
> +    platforms = lib.platforms.linux;
> +    maintainers = [ lib.maintainers.gilice ];
> +    sourceProvenance = [ lib.sourceTypes.fromSource ];

same
