From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openfreebuds: init at 0.17.1
Date: Sun, 27 Jul 2025 15:53:29 +0000
Message-ID: <428681.rc2234039547@nixpkgs.nixlore.dev>
In-Reply-To: <428681.patch.fbae6414248d@nixpkgs.nixlore.dev>
References: <428681@nixpkgs.nixlore.dev> <428681.patch.fbae6414248d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428681#discussion_r2234039547
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiocmd/default.nix b/pkgs/development/python-modules/aiocmd/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +  format = "setuptools";
> +
> +  meta = {
> +    description = "Asyncio-based automatic CLI creation tool using prompt-toolkit";
> +    homepage = "https://github.com/KimiNewt/aiocmd";
> +    license = lib.licenses.mit;
> +    maintainers = [ ];

and you must add yourself to these maintainers too
