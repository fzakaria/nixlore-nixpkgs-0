From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.just-playback: init at 0.1.8
Date: Thu, 09 Apr 2026 07:36:30 +0000
Message-ID: <507762.rc3056204286@nixpkgs.nixlore.dev>
In-Reply-To: <507762.patch.87748dcf3def@nixpkgs.nixlore.dev>
References: <507762@nixpkgs.nixlore.dev> <507762.patch.87748dcf3def@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507762#discussion_r3056204286
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/just-playback/default.nix b/pkgs/development/python-modules/just-playback/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  propagatedBuildInputs = [
> +    cffi
> +    tinytag
> +    pydub
> +  ];
> +
> +  meta = {
> +    description = "A small library for playing audio files in python, with essential playback functionality.";

```suggestion
    description = "Library for playing audio files in python, with essential playback functionality";
```
