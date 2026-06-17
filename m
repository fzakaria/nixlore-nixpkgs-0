From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gob: init at 3.5.0
Date: Wed, 17 Jun 2026 20:09:38 +0000
Message-ID: <530438.rc3431135817@nixpkgs.nixlore.dev>
In-Reply-To: <530438.patch.9c9f9a57a4e0@nixpkgs.nixlore.dev>
References: <530438@nixpkgs.nixlore.dev> <530438.patch.9c9f9a57a4e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530438#discussion_r3431135817
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gob/package.nix b/pkgs/by-name/go/gob/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ];
> +
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    description = "Process manager for AI agents and humans";
> +    homepage = "https://github.com/juanibiapina/gob";
> +    changelog = "https://github.com/juanibiapina/gob/blob/v${finalAttrs.version}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/juanibiapina/gob/blob/${finalAttrs.src.tag}/CHANGELOG.md";
```
