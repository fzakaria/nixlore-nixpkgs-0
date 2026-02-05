From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] typ2docx: init at 0.8.0; python3Packages.{saxonche, pdfservices-sdk}: init
Date: Thu, 05 Feb 2026 14:23:30 +0000
Message-ID: <467150.rc2769442211@nixpkgs.nixlore.dev>
In-Reply-To: <467150.patch.a3a919e22707@nixpkgs.nixlore.dev>
References: <467150@nixpkgs.nixlore.dev> <467150.patch.a3a919e22707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467150#discussion_r2769442211
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/saxonche/update.py b/pkgs/development/python-modules/saxonche/update.py
> @@ -0,0 +1,85 @@
> [...]
> +    with HERE.joinpath("releases.json").open("w") as fd:
> +        json.dump(releases, fd, indent=2)
> +        fd.write("\n")
> +
> +
> +wheels = {}
> +
> +python_versions = ["314", "313", "312", "311", "310"]

Can't we fetch that information from pypi?
