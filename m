From: "nartsisss" <nartsisss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] async-autotiling: init at 0.1.0
Date: Thu, 23 Oct 2025 08:30:32 +0000
Message-ID: <454816.rc2454340056@nixpkgs.nixlore.dev>
In-Reply-To: <454816.patch.dc08ddd2243f@nixpkgs.nixlore.dev>
References: <454816@nixpkgs.nixlore.dev> <454816.patch.dc08ddd2243f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454816#discussion_r2454340056
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/async-autotiling/package.nix b/pkgs/by-name/as/async-autotiling/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  cargoHash = "sha256-0kNjcM/dnPFvJdaIipTzeSICGMu8RdmfIP1g4YCAyZQ=";
> +
> +  meta = with lib; {
> +    description = "Automatically switch between horizontal/vertical split layout for sway(and possibly i3)";
> +    homepage = "https://github.com/Ruixi-rebirth/async-autotiling";
> +    license = licenses.mit;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ Ruixi-rebirth ];

```suggestion
    maintainers = with lib.maintainers; [ Ruixi-rebirth ];
```
