From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-vinput: init at 2.4.2
Date: Mon, 30 Nov 2026 20:22:36 +0000
Message-ID: <576811.rc4744983896@nixpkgs.nixlore.dev>
In-Reply-To: <576811.patch.c1ea8ed22da6@nixpkgs.nixlore.dev>
References: <576811@nixpkgs.nixlore.dev> <576811.patch.c1ea8ed22da6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576811#discussion_r4744983896
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-vinput/package.nix b/pkgs/by-name/fc/fcitx5-vinput/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description =
> +      if enableLocalAsr then
> +        "Voice input addon for Fcitx5 with local and cloud ASR"
> +      else
> +        "Voice input addon for Fcitx5, built without local ASR";

```suggestion
    description =
      if enableLocalAsr then
        "Voice input addon for Fcitx5 with local and cloud ASR"
      else
        "Voice input addon for Fcitx5 with only cloud ASR";
```
