From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stuntrally: 2.7 -> 3.3, modernize, and move to by name; ogre-next: init at 3.0.0
Date: Mon, 10 Nov 2025 23:07:42 +0000
Message-ID: <445054.rc2512277216@nixpkgs.nixlore.dev>
In-Reply-To: <445054.patch.d0ca39ce8b91@nixpkgs.nixlore.dev>
References: <445054@nixpkgs.nixlore.dev> <445054.patch.d0ca39ce8b91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445054#discussion_r2512277216
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stuntrally/package.nix b/pkgs/by-name/st/stuntrally/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +
> +  passthru = { inherit mygui; };
> +
> +  meta = with lib; {
> +    description = "Stunt Rally game with Track Editor, based on VDrift and OGRE";
> +    homepage = "http://stuntrally.tuxfamily.org/";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ pSub ];

```suggestion
    maintainers = with maintainers; [ pSub ];
    mainProgram = "stuntrally3";
```
