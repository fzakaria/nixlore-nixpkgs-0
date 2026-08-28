From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tooi: init at 0.27.0; textual-fspicker: init at 1.0.0
Date: Fri, 28 Aug 2026 13:54:06 +0000
Message-ID: <557307.rc3881136545@nixpkgs.nixlore.dev>
In-Reply-To: <557307.patch.75849b104709@nixpkgs.nixlore.dev>
References: <557307@nixpkgs.nixlore.dev> <557307.patch.75849b104709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557307#discussion_r3881136545
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual-fspicker/default.nix b/pkgs/development/python-modules/textual-fspicker/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "textual_fspicker" ];
> +
> +  meta = {
> +    description = "Textual widget library for picking things in the filesystem";
> +    homepage = "https://github.com/davep/textual-fspicker";
> +    changelog = "https://github.com/davep/textual-fspicker/blob/v${finalAttrs.version}/ChangeLog.md";

```suggestion
    changelog = "https://github.com/davep/textual-fspicker/blob/v${finalAttrs.src.tag}/ChangeLog.md";
```
