From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pointcloud: init at 1.2.5
Date: Thu, 23 Oct 2025 20:19:26 +0000
Message-ID: <454969.rc2457152098@nixpkgs.nixlore.dev>
In-Reply-To: <454969.rc2456657134@nixpkgs.nixlore.dev>
References: <454969@nixpkgs.nixlore.dev> <454969.rc2456657134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454969#discussion_r2457152098
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pointcloud.nix b/pkgs/servers/sql/postgresql/ext/pointcloud.nix
> @@ -0,0 +1,172 @@
> [...]
> +  '';
> +
> +  passthru.tests = {
> +    extension = postgresqlTestExtension {
> +      inherit (finalAttrs) finalPackage;
> +      # see https://pgpointcloud.github.io/pointcloud/concepts/schemas.html
> +      withPackages = [ "postgis" ];
> +      sql = ''

Good idea! So I moved everything in its own subfolder.
