From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brokkr-flash: init at 2.5.0
Date: Sat, 12 Sep 2026 10:26:02 +0000
Message-ID: <557450.rc3995937483@nixpkgs.nixlore.dev>
In-Reply-To: <557450.rc3979565720@nixpkgs.nixlore.dev>
References: <557450@nixpkgs.nixlore.dev> <557450.rc3979565720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557450#discussion_r3995937483
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brokkr-flash/package.nix b/pkgs/by-name/br/brokkr-flash/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  };
> +  fmtSrc = fetchFromGitHub {
> +    owner = "fmtlib";
> +    repo = "fmt";
> +    tag = "12.1.0";
> +    hash = "sha256-ZmI1Dv0ZabPlxa02OpERI47jp7zFfjpeWCy1WyuPYZ0=";
> +  };
> +in

Thanks for the hint, I didn't realize there were multiple versions of fmt and only tested the unpinned one.
I have updated the package with your patch.
