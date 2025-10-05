From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigfetch: init at 0.23.0
Date: Sun, 05 Oct 2025 20:10:25 +0000
Message-ID: <448939.rc2404646217@nixpkgs.nixlore.dev>
In-Reply-To: <448939.patch.2dc3a4251e30@nixpkgs.nixlore.dev>
References: <448939@nixpkgs.nixlore.dev> <448939.patch.2dc3a4251e30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448939#discussion_r2404646217
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zigfetch/package.nix b/pkgs/by-name/zi/zigfetch/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  buildInputs = [
> +    pciutils
> +  ];
> +
> +  doInstallCheck = true;
> +
> +  meta = {

Suggestion (non-blocking): You could add `changelog` field:
```nix
    changelog = "https://github.com/utox39/zigfetch/releases/tag/v${finalAttrs.version}";
```
