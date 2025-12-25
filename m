From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogogadget: init at 0.1.0
Date: Thu, 25 Dec 2025 13:33:42 +0000
Message-ID: <466733.rc2647040634@nixpkgs.nixlore.dev>
In-Reply-To: <466733.patch.ca4808c65569@nixpkgs.nixlore.dev>
References: <466733@nixpkgs.nixlore.dev> <466733.patch.ca4808c65569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466733#discussion_r2647040634
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gogogadget/package.nix b/pkgs/by-name/go/gogogadget/package.nix

```suggestion
    maintainers = with lib.maintainers; [ ethancedwards8 ];
    platforms = lib.platforms.all;
    mainProgram = "gogogoadget";
```
Also, add `versionCheckHook` to `nativeInstallCheckInputs` is possible.
