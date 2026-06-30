From: "chocoblocko9" <chocoblocko9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _3beans: init at 0-unstable-2026-06-17
Date: Tue, 30 Jun 2026 16:58:35 +0000
Message-ID: <528345.rc3500497029@nixpkgs.nixlore.dev>
In-Reply-To: <528345.patch.250a5883bf28@nixpkgs.nixlore.dev>
References: <528345@nixpkgs.nixlore.dev> <528345.patch.250a5883bf28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528345#discussion_r3500497029
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_3/_3beans/package.nix b/pkgs/by-name/_3/_3beans/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    wxwidgets_3_3
> +  ];
> +  buildInputs = [
> +    libepoxy
> +    wxwidgets_3_3

```suggestion
```

doesnt seem to be necessary? it built fine anyways, unless it causes it to not run properly idk
