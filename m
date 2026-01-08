From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sit: init at 0-unstable-2026-01-05
Date: Thu, 08 Jan 2026 05:15:04 +0000
Message-ID: <477964.rc2670894033@nixpkgs.nixlore.dev>
In-Reply-To: <477964.patch.dda906eeafd8@nixpkgs.nixlore.dev>
References: <477964@nixpkgs.nixlore.dev> <477964.patch.dda906eeafd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477964#discussion_r2670894033
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sit/package.nix b/pkgs/by-name/si/sit/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "thecloudexpanse";
> +    repo = "sit";
> +    rev = "8e3d6416c2b61db99c74e8f1224431dc33a50a34";
> +    hash = "sha256-uaeHntgvuyeRKJR7BmHtXdM+70xfdrd4WPQagXkWV/Q=";
> +  };
> +
> +  installPhase = ''

```suggestion
  installPhase = ''
    runHook preInstall
```
