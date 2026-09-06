From: "uuxyz" <uuxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dora-ssr: init at 1.9.2
Date: Sun, 06 Sep 2026 03:37:29 +0000
Message-ID: <559941.rc3942843665@nixpkgs.nixlore.dev>
In-Reply-To: <559941.rc3941242351@nixpkgs.nixlore.dev>
References: <559941@nixpkgs.nixlore.dev> <559941.rc3941242351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559941#discussion_r3942843665
X-GitHub-Login: uuxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dora-ssr/package.nix b/pkgs/by-name/do/dora-ssr/package.nix
> @@ -0,0 +1,203 @@
> [...]
> +    exec $out/libexec/dora-ssr --asset $out/share/dora-ssr/Assets "\$@"
> +    EOF
> +    chmod +x $out/bin/dora-ssr
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

Fixed in 8281ab237. I moved `with lib` to the top-level function arguments.
