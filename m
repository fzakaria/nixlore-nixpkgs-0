From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] midicomp: init at 0.2.0
Date: Mon, 23 Nov 2026 16:59:28 +0000
Message-ID: <592184.rc4669071263@nixpkgs.nixlore.dev>
In-Reply-To: <592184.patch.6d128fef8177@nixpkgs.nixlore.dev>
References: <592184@nixpkgs.nixlore.dev> <592184.patch.6d128fef8177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592184#discussion_r4669071263
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/midicomp/package.nix b/pkgs/by-name/mi/midicomp/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  doCheck = true;
> +
> +  meta = {
> +    description = "Convert SMF MIDI files to and from plain text";
> +    homepage = "https://github.com/markc/midicomp";

```suggestion
    homepage = "https://github.com/markc/midicomp";
    changelog = "https://github.com/markc/midicomp/releases/tag/v${finalAttrs.src.tag}"
```
