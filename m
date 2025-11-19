From: "Videl" <Videl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcamize: init at 2.0.1
Date: Wed, 19 Nov 2025 17:06:46 +0000
Message-ID: <462028.rc2542885422@nixpkgs.nixlore.dev>
In-Reply-To: <462028.patch.77b23f012c44@nixpkgs.nixlore.dev>
References: <462028@nixpkgs.nixlore.dev> <462028.patch.77b23f012c44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462028#discussion_r2542885422
X-GitHub-Login: Videl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webcamize/package.nix b/pkgs/by-name/we/webcamize/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install -Dm755 -t $out/bin bin/webcamize
> +  '';
> +
> +  meta = {
> +    description = "Use (almost) any camera as a webcam";
> +    homepage = "https://github.com/cowtoolz/webcamize";

```suggestion
    homepage = "https://github.com/cowtoolz/webcamize";
    changelog = "https://github.com/cowtoolz/webcamize/releases/tag/v${version}";
```
