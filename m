From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-applet-netspeed-widget: init at 3.1
Date: Tue, 15 Sep 2026 10:29:59 +0000
Message-ID: <558217.rc4014581997@nixpkgs.nixlore.dev>
In-Reply-To: <558217.patch.b918950307d6@nixpkgs.nixlore.dev>
References: <558217@nixpkgs.nixlore.dev> <558217.patch.b918950307d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558217#discussion_r4014581997
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasma-applet-netspeed-widget/package.nix b/pkgs/by-name/pl/plasma-applet-netspeed-widget/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "plasma-applet-netspeed-widget";
> +  version = "3.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "dfaust";
> +    repo = "plasma-applet-netspeed-widget";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
nit, feel free to ignore
