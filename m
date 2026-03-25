From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] cataclysmDDA: Add generic fix-point builder, add bright-nights & the-last-generation, clean-up
Date: Wed, 25 Mar 2026 14:51:10 +0000
Message-ID: <461699.rc2988781052@nixpkgs.nixlore.dev>
In-Reply-To: <461699.patch.ff845382d1fa@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev> <461699.patch.ff845382d1fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699#discussion_r2988781052
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/cataclysm-dda.section.md b/doc/packages/cataclysm-dda.section.md
> @@ -1,100 +1,162 @@
> [...]
> +  meta = {
> +    description = "super cool fork of Cataclysm DDA";
> +    longDescription = ''
> +      super cool fork of Cataclysm DDA
> +      Adds really cool things
> +    '';
> +    homepage = "supercoolcataclysm.org";
> +    changelog = "github.com/CoolPerson/cataclysm-super-cool/tag/${finalAttrs.version}";

```suggestion
    homepage = "https://supercoolcataclysm.org";
    changelog = "https://github.com/CoolPerson/cataclysm-super-cool/tag/${finalAttrs.version}";
```
