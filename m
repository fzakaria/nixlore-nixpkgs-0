From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octokit-graphql-schema: init at 15.26.1
Date: Mon, 14 Sep 2026 14:01:23 +0000
Message-ID: <563219.rc4005961218@nixpkgs.nixlore.dev>
In-Reply-To: <563219.patch.c917e2cb4dbd@nixpkgs.nixlore.dev>
References: <563219@nixpkgs.nixlore.dev> <563219.patch.c917e2cb4dbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563219#discussion_r4005961218
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/octokit-graphql-schema/package.nix b/pkgs/by-name/oc/octokit-graphql-schema/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    install -Dm644 schema.graphql schema.json -t "$out/share/octokit-graphql-schema"
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru = {
> +    graphql = "${finalAttrs.finalPackage}/share/octokit-graphql-schema/schema.graphql";
> +    json = "${finalAttrs.finalPackage}/share/octokit-graphql-schema/schema.json";

These seem to work
