From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sylkserver: 6.5.0 -> 6.6.0
Date: Sun, 24 May 2026 20:00:45 +0000
Message-ID: <517960.rc3295225660@nixpkgs.nixlore.dev>
In-Reply-To: <517960.patch.1147b90b92ac@nixpkgs.nixlore.dev>
References: <517960@nixpkgs.nixlore.dev> <517960.patch.1147b90b92ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517960#discussion_r3295225660
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sylkserver/package.nix b/pkgs/by-name/sy/sylkserver/package.nix
> @@ -3,41 +3,36 @@
> [...]
> +  build-system = with python3Packages; [
> +    setuptools
>    ];
>  
> -  build-system = [ python3Packages.setuptools ];
> -
>    dependencies = with python3Packages; [
>      autobahn

```suggestion
    autobahn
    cassandra-driver
```
Otherwise `$out/bin/sylk-db` fails.
