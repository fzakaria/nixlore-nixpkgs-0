From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.kenjutu: init at 0.2.4
Date: Fri, 31 Jul 2026 00:35:05 +0000
Message-ID: <547493.rc3687205059@nixpkgs.nixlore.dev>
In-Reply-To: <547493.r4824360554@nixpkgs.nixlore.dev>
References: <547493@nixpkgs.nixlore.dev> <547493.r4824360554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547493#discussion_r3687205059
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kenjutu-bin/package.nix b/pkgs/by-name/ke/kenjutu-bin/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  postInstall = ''
> +    wrapProgram $out/bin/kjn --prefix PATH : ${lib.makeBinPath [ jujutsu ]}
> +    wrapProgram $out/bin/kjc --prefix PATH : ${lib.makeBinPath [ jujutsu ]}
> +  '';
> +
> +  meta = {
> +    description = "Track your code review progress hunk-by-hunk through history rewrites for jj users";
> +    homepage = "https://github.com/Yuki-bun/kenjutu/tree/main";

```suggestion
    homepage = "https://github.com/Yuki-bun/kenjutu";
```
