From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hayabusa-sec: init at 3.3.0-unstable-2025-07-17
Date: Tue, 22 Jul 2025 13:00:58 +0000
Message-ID: <427422.rc2222461590@nixpkgs.nixlore.dev>
In-Reply-To: <427422.patch.a3fbf2c805b3@nixpkgs.nixlore.dev>
References: <427422@nixpkgs.nixlore.dev> <427422.patch.a3fbf2c805b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427422#discussion_r2222461590
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hayabusa-sec/package.nix b/pkgs/by-name/ha/hayabusa-sec/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Sigma-based threat hunting and fast forensics timeline generator for Windows event logs";
> +    homepage = "https://github.com/Yamato-Security/hayabusa";
> +    license = lib.licenses.agpl3Plus;
> +    maintainers = with lib.maintainers; [ d3vil0p3r ];

```suggestion
    maintainers = with lib.maintainers; [
      d3vil0p3r
      jk
    ];
```

I'd be happy to maintain this with you 🙂
