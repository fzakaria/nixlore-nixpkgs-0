From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vm-curator: init at 0.4.7
Date: Fri, 24 Apr 2026 13:51:28 +0000
Message-ID: <490323.rc3138132224@nixpkgs.nixlore.dev>
In-Reply-To: <490323.patch.a92f7f067f94@nixpkgs.nixlore.dev>
References: <490323@nixpkgs.nixlore.dev> <490323.patch.a92f7f067f94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490323#discussion_r3138132224
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vm/vm-curator/package.nix b/pkgs/by-name/vm/vm-curator/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-Nyq/i/MS24+5AaKs6mrsdmjO2BttqVzlLqIL6QEy1OA=";
> +  };
> +
> +  cargoHash = "sha256-ov6Sby916opRxsEas6DCPmcI6Dkqx00lvJII/o45oEI=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ udev ];
> +

Add versionCheckHook
