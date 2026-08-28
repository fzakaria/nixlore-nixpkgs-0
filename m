From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stashcat: init at 6.52.0
Date: Fri, 28 Aug 2026 05:11:14 +0000
Message-ID: <557065.rc3878072453@nixpkgs.nixlore.dev>
In-Reply-To: <557065.patch.c575fb5d8408@nixpkgs.nixlore.dev>
References: <557065@nixpkgs.nixlore.dev> <557065.patch.c575fb5d8408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557065#discussion_r3878072453
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stashcat/update.py b/pkgs/by-name/st/stashcat/update.py
> @@ -0,0 +1,139 @@
> [...]
> +
> +
> +def write_expression():
> +    latest = latest_packages(verified_packages())
> +    version = Version.re_valid_version.match(latest["stable"]["Version"]).group(
> +        "upstream_version"
> +    )
> +    os.system(f'update-source-version stashcat "{version}"')

Add the hash as an argument
