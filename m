From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ratty: init at 0.2.0
Date: Mon, 11 May 2026 21:07:48 +0000
Message-ID: <519090.rc3222155183@nixpkgs.nixlore.dev>
In-Reply-To: <519090.patch.31bb3428cd72@nixpkgs.nixlore.dev>
References: <519090@nixpkgs.nixlore.dev> <519090.patch.31bb3428cd72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519090#discussion_r3222155183
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ratty/package.nix b/pkgs/by-name/ra/ratty/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    hash = "sha256-fDNlyTOhwI1nzNf2/Z9DWtTEdJCZEDogLu13ETbpJAw=";
> +  };
> +
> +  cargoHash = "sha256-4oLBONIyC924UGTw0d9RzGvNBolWdLMzzC+mihcD3B0=";
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    makeWrapper

it would be preferable to use `makeBinaryWrapper`
