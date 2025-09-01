From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.streamlit-jupyter: init at 0.3.1
Date: Mon, 01 Sep 2025 09:57:15 +0000
Message-ID: <438959.rc2313479701@nixpkgs.nixlore.dev>
In-Reply-To: <438959.rc2313040366@nixpkgs.nixlore.dev>
References: <438959@nixpkgs.nixlore.dev> <438959.rc2313040366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438959#discussion_r2313479701
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stqdm/default.nix b/pkgs/development/python-modules/stqdm/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    poetry-core
> +  ];
> +
> +  dependencies = [
> +    tqdm
> +    streamlit
> +  ];
> +

Good call, thank you!
