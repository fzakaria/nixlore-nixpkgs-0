From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordcraft: init at 0.5.0
Date: Sun, 11 Oct 2026 16:51:14 +0000
Message-ID: <572119.rc4242391217@nixpkgs.nixlore.dev>
In-Reply-To: <572119.patch.e9d486a21620@nixpkgs.nixlore.dev>
References: <572119@nixpkgs.nixlore.dev> <572119.patch.e9d486a21620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572119#discussion_r4242391217
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wordcraft/package.nix b/pkgs/by-name/wo/wordcraft/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Word processor with DOCX, ODT and RTF support";
> +    homepage = "https://github.com/storytold/wordcraft";
> +    changelog = "https://github.com/storytold/wordcraft/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/storytold/wordcraft/releases/tag/${finalAttrs.src.tag}";
```
