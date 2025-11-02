From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wifitui : init at 0.7.1
Date: Sun, 02 Nov 2025 17:54:51 +0000
Message-ID: <452665.rc2484930310@nixpkgs.nixlore.dev>
In-Reply-To: <452665.patch.239f5cedfc74@nixpkgs.nixlore.dev>
References: <452665@nixpkgs.nixlore.dev> <452665.patch.239f5cedfc74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452665#discussion_r2484930310
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wifitui/package.nix b/pkgs/by-name/wi/wifitui/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +    hash = "sha256-pB+FmnkDfnOSD4319QP867cV9Bu8VWublEd48iTx27c=";
> +  };
> +
> +  vendorHash = "sha256-SEQPc13cefzT8SyuD3UmNtTDgcrXUGTX54SBrnOHJJw=";
> +
> +  meta = with lib; {
> +    description = "TUI for managing Wi-Fi connections";
> +    homepage = "https://github.com/greedoftheendless/wifitui-nix";

```suggestion
    homepage = "https://github.com/shazow/wifitui";
```

There's no need to maintain a fork overlay.
