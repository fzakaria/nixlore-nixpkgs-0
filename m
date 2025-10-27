From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: remove astronaut0212
Date: Mon, 27 Oct 2025 07:34:37 +0000
Message-ID: <456088.rc2464673281@nixpkgs.nixlore.dev>
In-Reply-To: <456088.patch.10760f8ce61c@nixpkgs.nixlore.dev>
References: <456088@nixpkgs.nixlore.dev> <456088.patch.10760f8ce61c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456088#discussion_r2464673281
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-bamboo/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-bamboo/default.nix
> @@ -44,6 +44,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/BambooEngine/ibus-bamboo";
>      license = licenses.gpl3;
>      platforms = platforms.linux;
> -    maintainers = with maintainers; [ astronaut0212 ];
> +    maintainers = with maintainers; [ ];

```suggestion
    maintainers = [ ];
```
If possible, could you rewrite your commit to apply this change in order to ensure the formatting CI check passes?
