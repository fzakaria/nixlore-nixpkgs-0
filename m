From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle: pass through wrapper override arguments to unwrapped Gradle
Date: Sun, 02 Nov 2025 23:15:17 +0000
Message-ID: <457911.rc2485079314@nixpkgs.nixlore.dev>
In-Reply-To: <457911.patch.637ff94be042@nixpkgs.nixlore.dev>
References: <457911@nixpkgs.nixlore.dev> <457911.patch.637ff94be042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457911#discussion_r2485079314
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -675,6 +675,7 @@ mapAliases {
>    graalvm-oracle = throw "'graalvm-oracle' has been renamed to/replaced by 'graalvmPackages.graalvm-oracle'"; # Converted to throw 2025-10-27
>    graalvmCEPackages = throw "'graalvmCEPackages' has been renamed to/replaced by 'graalvmPackages'"; # Converted to throw 2025-10-27
>    gradience = throw "`gradience` has been removed because it was archived upstream."; # Added 2025-09-20
> +  gradleGen = throw "'gradleGen' has been moved to `gradle-packages.mkGradle`."; # Added 2025-11-02

Technically these were removed so it is nice to indicate it to users.
