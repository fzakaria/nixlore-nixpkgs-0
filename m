From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] _0wm-{client,server}: init
Date: Mon, 30 Nov 2026 15:49:03 +0000
Message-ID: <592528.rc4741639256@nixpkgs.nixlore.dev>
In-Reply-To: <592528.rc4740257685@nixpkgs.nixlore.dev>
References: <592528@nixpkgs.nixlore.dev> <592528.rc4740257685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592528#discussion_r4741639256
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_0/_0wm-client/package.nix b/pkgs/by-name/_0/_0wm-client/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    ''}
> +
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    makeWrapper ${lib.getExe serve} $out/bin/0wm-client \
> +      --prefix PATH : ${lib.makeBinPath [ xsel ]} \

It's not something important, though. Just a convenience for copying the address when `serve` starts.
