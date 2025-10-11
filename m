From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msgpack-tools: unbreak
Date: Sat, 11 Oct 2025 05:30:12 +0000
Message-ID: <436281.rc2422507314@nixpkgs.nixlore.dev>
In-Reply-To: <436281.patch.da207bf89e7d@nixpkgs.nixlore.dev>
References: <436281@nixpkgs.nixlore.dev> <436281.patch.da207bf89e7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436281#discussion_r2422507314
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msgpack-tools/package.nix b/pkgs/by-name/ms/msgpack-tools/package.nix
> @@ -4,48 +4,60 @@
> [...]
> +  rapidjson = fetchurl {
> +    url = "https://github.com/miloyip/rapidjson/archive/9bd618f545ab647e2c3bcbf2f1d87423d6edf800.tar.gz";
> +    hash = "sha256-O66yxOidLgLqk5+PAuP67H8eDxnVOK+3BQCQPjrPVxM=";
> +  };
> +  mpack = fetchurl {
> +    url = "https://github.com/ludocode/mpack/archive/df17e83f0fa8571b9cd0d8ccf38144fa90e244d1.tar.gz";
> +    hash = "sha256-hyiXygbAHnNgF4TIg+DemBvtdBnSgJ7fAhknVuL+T/c=";
> +  };

fetchFromGitHub can be used.
