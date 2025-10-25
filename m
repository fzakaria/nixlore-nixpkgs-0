From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adjustor: init at 3.11.8
Date: Sat, 25 Oct 2025 09:08:28 +0000
Message-ID: <453542.rc2462681567@nixpkgs.nixlore.dev>
In-Reply-To: <453542.patch.0731872d157c@nixpkgs.nixlore.dev>
References: <453542@nixpkgs.nixlore.dev> <453542.patch.0731872d157c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453542#discussion_r2462681567
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adjustor/package.nix b/pkgs/by-name/ad/adjustor/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  # This package doesn't have upstream tests.
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/hhd-dev/adjustor/";
> +    description = "Adjustor TDP plugin for Handheld Daemon";
> +    platforms = platforms.linux;
> +    license = licenses.gpl3Only;

```suggestion
    license = lib.licenses.gpl3Only;
```
