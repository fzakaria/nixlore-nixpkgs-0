From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbrr: init at 0.4.0
Date: Tue, 29 Sep 2026 06:39:05 +0000
Message-ID: <557438.rc4130383938@nixpkgs.nixlore.dev>
In-Reply-To: <557438.patch.ea9dc6dec0c4@nixpkgs.nixlore.dev>
References: <557438@nixpkgs.nixlore.dev> <557438.patch.ea9dc6dec0c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557438#discussion_r4130383938
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upbrr/package.nix b/pkgs/by-name/up/upbrr/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +    };
> +  };
> +
> +  meta = {
> +    description = "Guided private-tracker upload preparation: metadata, dupe checks, screenshots, descriptions, submission, and torrent-client integration";
> +    license = lib.licenses.gpl2Plus;
> +    homepage = "https://upbrr.com";
> +    changelog = "https://github.com/autobrr/upbrr/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/autobrr/upbrr/releases/tag/${finalAttrs.src.tag}";
```
This is more semantically correct and you already derived it.
