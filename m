From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Sat, 02 May 2026 03:09:36 +0000
Message-ID: <482821.rc3175998384@nixpkgs.nixlore.dev>
In-Reply-To: <482821.patch.ad71265d353c@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev> <482821.patch.ad71265d353c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821#discussion_r3175998384
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/README.md b/pkgs/applications/editors/vscode/extensions/README.md
> @@ -15,6 +18,24 @@
> [...]
> +
> +  For per-extension opt-out (e.g., under Darwin's strict sandbox where the verifier cannot access the system keychain),
> +  set `allowMissingVsceSign = true` via `.override`:
> +  ```nix
> +  (pkgs.vscode-extensions.publisher.extension.override { allowMissingVsceSign = true; })
> +  ```
> +  Extensions that wish to support this opt-out must accept `allowMissingVsceSign ? false` in their function signature and
> +  `inherit` it into `buildVscodeMarketplaceExtension`.

same
