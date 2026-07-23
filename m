From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mactrix: init at 0.3.0
Date: Thu, 23 Jul 2026 12:09:10 +0000
Message-ID: <504268.rc3637952724@nixpkgs.nixlore.dev>
In-Reply-To: <504268.patch.f2fbaa1fd341@nixpkgs.nixlore.dev>
References: <504268@nixpkgs.nixlore.dev> <504268.patch.f2fbaa1fd341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504268#discussion_r3637952724
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mactrix/package.nix b/pkgs/by-name/ma/mactrix/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +      A native macOS client for Matrix – an open protocol for decentralised, secure communications.
> +
> +      Mactrix is built with Apple's SwiftUI framework to provide seamless native integration with macOS.
> +      It leverages the robust matrix-rust-sdk for stability and performance.
> +    '';
> +    homepage = "https://github.com/viktorstrate/mactrix";
> +    changelog = "https://github.com/viktorstrate/mactrix/releases/tag/v${version}";
> +    license = lib.licenses.gpl3Plus;

explicitly set mainProgram
```suggestion
    mainProgram = "mactrix";
    license = lib.licenses.gpl3Plus;
```
