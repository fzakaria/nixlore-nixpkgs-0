From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vicinae: init at 0.15.5
Date: Sun, 26 Oct 2025 16:08:43 +0000
Message-ID: <451675.rc2463897244@nixpkgs.nixlore.dev>
In-Reply-To: <451675.rc2463865924@nixpkgs.nixlore.dev>
References: <451675@nixpkgs.nixlore.dev> <451675.rc2463865924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451675#discussion_r2463897244
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    }"
> +  ];
> +
> +  meta = {
> +    description = "A focused launcher for your desktop — native, fast, extensible";
> +    homepage = "https://github.com/vicinaehq/vicinae";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ zstg ];

Ah okay. I was under the impression that `with` was generally being phased out (I'm not particularly involved in nixpkgs things), but if that's the norm, sounds good to me.
