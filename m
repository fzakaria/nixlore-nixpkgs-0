From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspi-utils: init at 0-unstable-2025-10-02
Date: Thu, 09 Oct 2025 14:56:16 +0000
Message-ID: <449925.rc2417072072@nixpkgs.nixlore.dev>
In-Reply-To: <449925.rc2414668312@nixpkgs.nixlore.dev>
References: <449925@nixpkgs.nixlore.dev> <449925.rc2414668312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449925#discussion_r2417072072
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raspi-utils/package.nix b/pkgs/by-name/ra/raspi-utils/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "raspberrypi";
> +    repo = "utils";
> +    rev = "9f61b87db715fe9729305e242de8412d8db4153c";
> +    hash = "sha256-LAEAjxb6+lQKo2VUknkuZa5sK37k6SjF+imj/7qyOe4=";
> +  };
> +

I generally preferring patching but if there is a lot of stuff to patch then don't waste your time and just wrap (use makeBinaryWrapper)
