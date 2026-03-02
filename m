From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.modal: init at 1.3.5
Date: Mon, 02 Mar 2026 18:58:38 +0000
Message-ID: <493089.rc2874129254@nixpkgs.nixlore.dev>
In-Reply-To: <493089.patch.81de696839d7@nixpkgs.nixlore.dev>
References: <493089@nixpkgs.nixlore.dev> <493089.patch.81de696839d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493089#discussion_r2874129254
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/modal/default.nix b/pkgs/development/python-modules/modal/default.nix
> @@ -0,0 +1,138 @@
> [...]
> +  dontCheckRuntimeDeps = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Python client library for Modal (serverless compute provider)";
> +    homepage = "https://github.com/modal-labs/modal-client";
> +    changelog = "https://github.com/modal-labs/modal-client/blob/${src.rev}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/modal-labs/modal-client/blob/${finalAttrs.src.tag}/CHANGELOG.md";
```
