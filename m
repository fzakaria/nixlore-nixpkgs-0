From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] typ2docx: init at 0.8.0; python3Packages.{saxonche, pdfservices-sdk}: init
Date: Thu, 05 Feb 2026 14:24:17 +0000
Message-ID: <467150.rc2769445956@nixpkgs.nixlore.dev>
In-Reply-To: <467150.patch.a3a919e22707@nixpkgs.nixlore.dev>
References: <467150@nixpkgs.nixlore.dev> <467150.patch.a3a919e22707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467150#discussion_r2769445956
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/saxonche/update.py b/pkgs/development/python-modules/saxonche/update.py
> @@ -0,0 +1,85 @@
> [...]
> +    for system in systems:
> +        platform = system_to_platform(python_version, system)
> +        wheels[f"{python_version}-{system}"] = {
> +            "platform": platform,
> +        }
> +
> +
> +resp = requests.get("https://pypi.org/pypi/saxonche/json")

yeah, that's the API endpoint we can use to get all info instead of hardcoding python versions abobve.
