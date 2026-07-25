From: "numkem" <numkem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recoll-krunner: init at ${recoll.version}
Date: Sat, 25 Jul 2026 16:06:50 +0000
Message-ID: <541568.rc3650485269@nixpkgs.nixlore.dev>
In-Reply-To: <541568.rc3650316790@nixpkgs.nixlore.dev>
References: <541568@nixpkgs.nixlore.dev> <541568.rc3650316790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541568#discussion_r3650485269
X-GitHub-Login: numkem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recoll-krunner/package.nix b/pkgs/by-name/re/recoll-krunner/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    kdePackages.kio
> +    kdePackages.krunner
> +    recoll
> +    xapian
> +  ];
> +
> +  postPatch = ''
> +    rm -f ./kde/krunner/CMakeLists-KF5.txt

Done with latest commit.
