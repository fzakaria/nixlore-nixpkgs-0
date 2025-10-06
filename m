From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvdpau-va-gl: update to latest git
Date: Mon, 06 Oct 2025 19:53:42 +0000
Message-ID: <449230.rc2408236333@nixpkgs.nixlore.dev>
In-Reply-To: <449230.patch.69be2cd8d001@nixpkgs.nixlore.dev>
References: <449230@nixpkgs.nixlore.dev> <449230.patch.69be2cd8d001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449230#discussion_r2408236333
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvdpau-va-gl/package.nix b/pkgs/by-name/li/libvdpau-va-gl/package.nix
> @@ -15,15 +15,15 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "i-rinat";
>      repo = "libvdpau-va-gl";
> -    rev = "v${version}";
> -    sha256 = "0asndybfv8xb0fx73sjjw5kydqrahqkm6n04lh589pbf18s5qlld";
> +    rev = "a845e8720d900e4bcc89e7ee16106ce63b44af0d";
> +    sha256 = "sha256-CtpyWod+blqC3u12MaQyqFOXurCP5Rb2PYq7PoaoASA=";

Since we're touching this line anyway,

```suggestion
    hash = "sha256-CtpyWod+blqC3u12MaQyqFOXurCP5Rb2PYq7PoaoASA=";
```
