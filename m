From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atuin-desktop: init at 0.1.3
Date: Sun, 05 Oct 2025 14:53:31 +0000
Message-ID: <448422.rc2404521166@nixpkgs.nixlore.dev>
In-Reply-To: <448422.patch.d34bcc2b5891@nixpkgs.nixlore.dev>
References: <448422@nixpkgs.nixlore.dev> <448422.patch.d34bcc2b5891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448422#discussion_r2404521166
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atuin-desktop/package.nix b/pkgs/by-name/at/atuin-desktop/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +  meta = {
> +    description = "Atuin Desktop";
> +    homepage = "https://atuin.sh/#desktop-section";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [
> +      randoneering
> +      dzervas
> +    ];

```suggestion
    ];
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
```
