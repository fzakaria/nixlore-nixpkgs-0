From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miasma: init at 0.4.3
Date: Mon, 19 Oct 2026 23:04:12 +0000
Message-ID: <504917.rc4319750838@nixpkgs.nixlore.dev>
In-Reply-To: <504917.patch.71957011e373@nixpkgs.nixlore.dev>
References: <504917@nixpkgs.nixlore.dev> <504917.patch.71957011e373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504917#discussion_r4319750838
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miasma/package.nix b/pkgs/by-name/mi/miasma/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-PddTPwQNrLn64CJkPxSsk8N/JVA2Kw7VFCzGt36Virk=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [
> +    openssl

doesnt seem to be necessary, at least on linux
