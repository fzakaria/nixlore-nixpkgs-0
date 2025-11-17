From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.elkoep-aio-mqtt: init at 0.1.0b4
Date: Mon, 17 Nov 2025 04:02:50 +0000
Message-ID: <462161.rc2532625541@nixpkgs.nixlore.dev>
In-Reply-To: <462161.patch.a5140ab27c95@nixpkgs.nixlore.dev>
References: <462161@nixpkgs.nixlore.dev> <462161.patch.a5140ab27c95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462161#discussion_r2532625541
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/elkoep-aio-mqtt/default.nix b/pkgs/development/python-modules/elkoep-aio-mqtt/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "inelsmqtt" ];
> +
> +  meta = {
> +    description = "Python library for iNELS mqtt protocol";
> +    homepage = "https://github.com/epdevlab/elkoep-aio-mqtt";
> +    changelog = "https://github.com/epdevlab/elkoep-aio-mqtt/releases";

Why not
```suggestion
    changelog = "https://github.com/epdevlab/elkoep-aio-mqtt/releases/tag/${src.tag}";
```
?
