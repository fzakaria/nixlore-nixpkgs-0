From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] junixsocket{,-native}-common: init at 2.10.1
Date: Wed, 20 Aug 2025 23:02:20 +0000
Message-ID: <427538.rc2289475088@nixpkgs.nixlore.dev>
In-Reply-To: <427538.rc2288778184@nixpkgs.nixlore.dev>
References: <427538@nixpkgs.nixlore.dev> <427538.rc2288778184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427538#discussion_r2289475088
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/junixsocket-native-common/package.nix b/pkgs/by-name/ju/junixsocket-native-common/package.nix
> @@ -0,0 +1,15 @@
> [...]
> +}:
> +
> +fetchMavenArtifact {
> +  groupId = "com.kohlschutter.junixsocket";
> +  artifactId = "junixsocket-native-common";
> +  inherit (junixsocket-common) version;
> +  hash = "sha256-ASbOC68c61de9ReAfU0rFLnzLwYYAgThLsc6tKdyVno=";
> +  meta = junixsocket-common.meta // {

Ok, done!
