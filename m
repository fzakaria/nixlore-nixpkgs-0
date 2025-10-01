From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tts-mod-vault: init at 1.3.0
Date: Wed, 01 Oct 2025 03:54:49 +0000
Message-ID: <447626.rc2393391111@nixpkgs.nixlore.dev>
In-Reply-To: <447626.patch.c6e9f7fe6519@nixpkgs.nixlore.dev>
References: <447626@nixpkgs.nixlore.dev> <447626.patch.c6e9f7fe6519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447626#discussion_r2393391111
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tts-mod-vault/package.nix b/pkgs/by-name/tt/tts-mod-vault/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +flutter329.buildFlutterApplication rec {
> +  pname = "tts-mod-vault";
> +  version = "1.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "markomijic";
> +    repo = "TTS-Mod-Vault";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
