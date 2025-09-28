From: "dyegoaurelio" <dyegoaurelio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forge-mtg: 2.0.05 -> 2.0.06
Date: Sun, 28 Sep 2025 13:47:12 +0000
Message-ID: <446810.rc2385867173@nixpkgs.nixlore.dev>
In-Reply-To: <446810.patch.9d458193845e@nixpkgs.nixlore.dev>
References: <446810@nixpkgs.nixlore.dev> <446810.patch.9d458193845e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446810#discussion_r2385867173
X-GitHub-Login: dyegoaurelio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forge-mtg/no-launch4j.patch b/pkgs/by-name/fo/forge-mtg/no-launch4j.patch
> @@ -1,124 +1,124 @@
> [...]
> -@@ -71,62 +71,6 @@
> -                 </executions>
> +diff --git a/forge-gui-mobile-dev/pom.xml b/forge-gui-mobile-dev/pom.xml
> +--- a/forge-gui-mobile-dev/pom.xml
> ++++ b/forge-gui-mobile-dev/pom.xml
> +@@ -61,57 +61,6 @@
> +                 </configuration>
>               </plugin>

I addressed this unnecessary diff at #446912
