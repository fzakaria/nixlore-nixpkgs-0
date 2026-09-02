From: "gamebeaker" <gamebeaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinyMediaManager: init at 5.3.2
Date: Wed, 02 Sep 2026 14:04:48 +0000
Message-ID: <543024.rc3914945710@nixpkgs.nixlore.dev>
In-Reply-To: <543024.rc3914643816@nixpkgs.nixlore.dev>
References: <543024@nixpkgs.nixlore.dev> <543024.rc3914643816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543024#discussion_r3914945710
X-GitHub-Login: gamebeaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinymediamanager/package.nix b/pkgs/by-name/ti/tinymediamanager/package.nix
> @@ -0,0 +1,182 @@
> [...]
> +    };
> +  };
> +
> +  sysSrc =
> +    sources.${stdenv.hostPlatform.system}
> +      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
> +
> +  autoPatchelfBuildInputs = [

i made it inline.
