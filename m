From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asahi-plymouth-theme: init at 0.2
Date: Tue, 12 Aug 2025 01:20:05 +0000
Message-ID: <432344.rc2268352421@nixpkgs.nixlore.dev>
In-Reply-To: <432344.patch.1c0a031eb76c@nixpkgs.nixlore.dev>
References: <432344@nixpkgs.nixlore.dev> <432344.patch.1c0a031eb76c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432344#discussion_r2268352421
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asahi-plymouth-theme/package.nix b/pkgs/by-name/as/asahi-plymouth-theme/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "Plymouth theme for Asahi Linux on Apple Silicon Macs";
> +    homepage = "https://github.com/AsahiLinux/asahi-plymouth";
> +    downloadPage = "";

```suggestion
```
