From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redisjson: init at 8.10.0; redistimeseries: init at 8.10.1
Date: Sat, 30 May 2026 19:50:07 +0000
Message-ID: <525226.rc3329221262@nixpkgs.nixlore.dev>
In-Reply-To: <525226.patch.3cb9462edc2f@nixpkgs.nixlore.dev>
References: <525226@nixpkgs.nixlore.dev> <525226.patch.3cb9462edc2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525226#discussion_r3329221262
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redisjson/package.nix b/pkgs/by-name/re/redisjson/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  cargoHash = "sha256-EXFR0hM5IX2shMrZRmD0an+xg8vAhlKDoQVDxrH+h0A=";
> +
> +  nativeBuildInputs = [
> +    rustPlatform.bindgenHook
> +  ];
> +
> +  # Try to keep redis modules in sync with the version of redis.
> +  passthru = {

Could be collapsed into `passthru.updateScript`
