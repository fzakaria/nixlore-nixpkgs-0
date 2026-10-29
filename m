From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esp-rust-bin: init at 1.99.0.0, flipperzero-tools: init at 0.15.0
Date: Thu, 29 Oct 2026 08:49:56 +0000
Message-ID: <580047.rc4410318951@nixpkgs.nixlore.dev>
In-Reply-To: <580047.patch.dd274f53ae36@nixpkgs.nixlore.dev>
References: <580047@nixpkgs.nixlore.dev> <580047.patch.dd274f53ae36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580047#discussion_r4410318951
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flipperzero-tools/package.nix b/pkgs/by-name/fl/flipperzero-tools/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Host tools for Rust on the Flipper Zero: FAP linker, serial storage and app runner";
> +    homepage = "https://github.com/flipperzero-rs/flipperzero";
> +    changelog = "https://github.com/flipperzero-rs/flipperzero/blob/v${finalAttrs.version}/CHANGELOG.md";

```suggestion
    homepage = "https://github.com/flipperzero-rs/flipperzero-rs";
    changelog = "https://github.com/flipperzero-rs/flipperzero-rs/blob/v${finalAttrs.version}/CHANGELOG.md";
```
