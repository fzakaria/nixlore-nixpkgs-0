From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tt-umd: init 0.9.6
Date: Thu, 07 May 2026 08:38:17 +0000
Message-ID: <494239.rc3200048439@nixpkgs.nixlore.dev>
In-Reply-To: <494239.rc3198012170@nixpkgs.nixlore.dev>
References: <494239@nixpkgs.nixlore.dev> <494239.rc3198012170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494239#discussion_r3200048439
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanobind/package.nix b/pkgs/by-name/na/nanobind/package.nix
> @@ -0,0 +1,27 @@
> +{

I don't know. Why isn't this using `toPythonApplication`? Is the python build building something else?
