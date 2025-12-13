From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setserial: undrop, adopt and fix build
Date: Sat, 13 Dec 2025 01:17:07 +0000
Message-ID: <469970.rc2615954820@nixpkgs.nixlore.dev>
In-Reply-To: <469970.patch.f86e8a5dfabd@nixpkgs.nixlore.dev>
References: <469970@nixpkgs.nixlore.dev> <469970.patch.f86e8a5dfabd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469970#discussion_r2615954820
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/setserial/package.nix b/pkgs/by-name/se/setserial/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +      --replace-fail /usr/man/ /share/man/ \
> +      --replace-fail DESTDIR out
> +  '';
> +
> +  preInstall = ''mkdir -p "$out/bin" "$out/share/man/man8"'';
> +
> +  meta = {
> +    description = "Serial port configuration utility";

```suggestion
    description = "Serial port configuration utility";
    homepage = "https://setserial.sourceforge.net";
```
