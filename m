From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nzbhydra2: build JAR from source
Date: Fri, 05 Dec 2025 10:01:02 +0000
Message-ID: <467584.rc2592094681@nixpkgs.nixlore.dev>
In-Reply-To: <467584.patch.0eda65a462ab@nixpkgs.nixlore.dev>
References: <467584@nixpkgs.nixlore.dev> <467584.patch.0eda65a462ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467584#discussion_r2592094681
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nz/nzbhydra2/package.nix b/pkgs/by-name/nz/nzbhydra2/package.nix
> @@ -1,39 +1,85 @@
> [...]
> +    "org.apache.maven.surefire:surefire-junit4:3.0.0-M2"
> +    "org.apache.maven.surefire:surefire-junit-platform:2.22.2"
> +    "org.apache.maven.surefire:surefire-junit-platform:3.0.0-M2"
> +    "org.apache.maven.surefire:surefire-junit-platform:3.2.5"
> +    "org.junit.platform:junit-platform-surefire-provider:1.3.2"
> +  ];
> +
> +  doCheck = false;

Do we want to run tests here, given we're pulling deps for them?
