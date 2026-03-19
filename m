From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiwix-apple: init at 3.13.0
Date: Thu, 19 Mar 2026 19:28:32 +0000
Message-ID: <500784.rc2962249382@nixpkgs.nixlore.dev>
In-Reply-To: <500784.rc2949911354@nixpkgs.nixlore.dev>
References: <500784@nixpkgs.nixlore.dev> <500784.rc2949911354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500784#discussion_r2962249382
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kiwix-apple/package.nix b/pkgs/by-name/ki/kiwix-apple/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    undmg
> +    makeWrapper
> +  ];
> +
> +  postInstall = ''
> +    mkdir -p $out/{Applications,bin}
> +    mv Kiwix.app $out/Applications/
> +    makeWrapper $out/Applications/Kiwix.app/Contents/MacOS/Kiwix $out/bin/kiwix

That's just my personal preference.  I like more clarity in scrips.  It was a nitpick so you can disregard.
