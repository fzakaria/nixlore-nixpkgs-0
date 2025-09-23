From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.appium-python-client: init at 5.2.4
Date: Tue, 23 Sep 2025 05:41:59 +0000
Message-ID: <440097.rc2371218289@nixpkgs.nixlore.dev>
In-Reply-To: <440097.rc2344384906@nixpkgs.nixlore.dev>
References: <440097@nixpkgs.nixlore.dev> <440097.rc2344384906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440097#discussion_r2371218289
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/appium-python-client/default.nix b/pkgs/development/python-modules/appium-python-client/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  build-system = [ hatchling ];
> +
> +  buildInputs = [
> +    selenium
> +  ];
> +

Changed to `dependencies` as per the comment below.
