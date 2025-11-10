From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lue: init at 0.3.1
Date: Mon, 10 Nov 2025 02:10:41 +0000
Message-ID: <434726.rc2508525453@nixpkgs.nixlore.dev>
In-Reply-To: <434726.rc2508452874@nixpkgs.nixlore.dev>
References: <434726@nixpkgs.nixlore.dev> <434726.rc2508452874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434726#discussion_r2508525453
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lue/package.nix b/pkgs/by-name/lu/lue/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  optional-dependencies = with python3.pkgs; {
> +    kokoro = [
> +      huggingface-hub
> +      kokoro
> +      soundfile
> +    ];
> +  };
> +

I have, but I'm not sure how to test it in a pure shell.  I don't know if ffprobe is working because ffmpeg is installed on my system.
