From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdk-ciel: init at 2.3.1
Date: Sun, 14 Dec 2025 18:36:22 +0000
Message-ID: <470163.rc2617389820@nixpkgs.nixlore.dev>
In-Reply-To: <470163.rc2614905257@nixpkgs.nixlore.dev>
References: <470163@nixpkgs.nixlore.dev> <470163.rc2614905257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470163#discussion_r2617389820
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/python-ciel/package.nix b/pkgs/by-name/py/python-ciel/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "fossi-foundation";
> +    repo = "ciel";
> +    rev = "${version}";
> +    hash = "sha256-/B4s0X+/2rTkR81zK5fwFKmMAgfFYH2n/6etH7WYyik=";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [

No, see above.
