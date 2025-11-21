From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: build from source
Date: Fri, 21 Nov 2025 13:22:20 +0000
Message-ID: <442910.rc2549749335@nixpkgs.nixlore.dev>
In-Reply-To: <442910.patch.92e88666c246@nixpkgs.nixlore.dev>
References: <442910@nixpkgs.nixlore.dev> <442910.patch.92e88666c246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442910#discussion_r2549749335
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/documentation.nix b/pkgs/servers/nextcloud/documentation.nix
> @@ -0,0 +1,64 @@
> [...]
> +    cp -r user_manual/_build/html/en $out/user
> +    cp -r user_manual/_build/pdf/NextcloudUserManual.pdf "$out/Nextcloud Manual.pdf"
> +    cp -r admin_manual/_build/html/release $out/admin
> +  '';
> +
> +  meta = {
> +    description = "User and admin documentation for Nextcloud";
> +    homepage = "https://nextcloud.com";

```suggestion
    homepage = "https://docs.nextcloud.com/";
```
