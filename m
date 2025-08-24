From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediasynclite 0.4.2 -> cleanup
Date: Sun, 24 Aug 2025 14:43:00 +0000
Message-ID: <436222.rc2296689002@nixpkgs.nixlore.dev>
In-Reply-To: <436222.patch.e4e17465af6c@nixpkgs.nixlore.dev>
References: <436222@nixpkgs.nixlore.dev> <436222.patch.e4e17465af6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436222#discussion_r2296689002
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mediasynclite/package.nix b/pkgs/by-name/me/mediasynclite/package.nix
> @@ -37,16 +39,43 @@ stdenv.mkDerivation rec {
> [...]
> +      type = "Application";
> +      icon = "mediasynclite";
> +    })
> +  ];
> +
>    meta = with lib; {
> -    description = "Linux-native graphical uploader for iBroadcast";
> +    description = "A Linux-native graphical uploader for iBroadcast";

```suggestion
    description = "Linux-native graphical uploader for iBroadcast";
```
`meta.description` must not start with the definite or an indefinite article
