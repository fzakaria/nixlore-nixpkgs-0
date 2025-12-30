From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jitwatch: init at 1.5.0
Date: Tue, 30 Dec 2025 16:24:28 +0000
Message-ID: <436201.rc2653350241@nixpkgs.nixlore.dev>
In-Reply-To: <436201.rc2651955970@nixpkgs.nixlore.dev>
References: <436201@nixpkgs.nixlore.dev> <436201.rc2651955970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436201#discussion_r2653350241
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ji/jitwatch/package.nix b/pkgs/by-name/ji/jitwatch/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +let
> +  jdk = openjdk.override {
> +    enableJavaFX = true;
> +  };
> +in
> +maven.buildMavenPackage rec {
> +  pname = "jitwatch";
> +  version = "1.4.9";

Thanks, updated
