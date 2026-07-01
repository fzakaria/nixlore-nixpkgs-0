From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add NekoBox
Date: Wed, 01 Jul 2026 12:57:02 +0000
Message-ID: <505890.rc3506060750@nixpkgs.nixlore.dev>
In-Reply-To: <505890.patch.d044c6ae26a3@nixpkgs.nixlore.dev>
References: <505890@nixpkgs.nixlore.dev> <505890.patch.d044c6ae26a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505890#discussion_r3506060750
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nekobox/package.nix b/pkgs/by-name/ne/nekobox/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +#  installPhase = ''
> +#  '';
> +
> +  meta = with pkgs.lib; {
> +    description = "NyameBox, The Original NekoBox Rebranded, the cross-platform Qt proxy utility, empowered by sing-box and thrift";
> +    homepage = "https://github.com/qr243vbi/nekobox";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ "qr243vbi" ];

```suggestion
    maintainers = with maintainers; [ qr243vbi ];
```
You need to add your entry to maintainer-list.nix
