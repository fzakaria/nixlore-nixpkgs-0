From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: add coqWithPackages/coqWithPackages' functions
Date: Sun, 21 Sep 2025 18:14:40 +0000
Message-ID: <444257.rc2366334515@nixpkgs.nixlore.dev>
In-Reply-To: <444257.rc2365697245@nixpkgs.nixlore.dev>
References: <444257@nixpkgs.nixlore.dev> <444257.rc2365697245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444257#discussion_r2366334515
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/coq/with-packages.nix b/pkgs/applications/science/logic/coq/with-packages.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  coqPath = lib.makeSearchPath "user-contrib" (
> +    map (x: "${x}/lib/coq/${coq.coq-version}") allPackages
> +  );
> +
> +  ocamlPath = lib.makeSearchPath "site-lib" (
> +    map (x: "${x}/lib/ocaml/${coq.ocaml.version}") ([ coq.ocamlPackages.findlib ] ++ allPackages)
> +  );

Done
