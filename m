From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-client: init at 26.7.0
Date: Wed, 05 Aug 2026 21:36:25 +0000
Message-ID: <506686.rc3724234807@nixpkgs.nixlore.dev>
In-Reply-To: <506686.patch.bd9fc106bbd1@nixpkgs.nixlore.dev>
References: <506686@nixpkgs.nixlore.dev> <506686.patch.bd9fc106bbd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506686#discussion_r3724234807
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-client/package.nix b/pkgs/by-name/ac/actual-client/package.nix
> @@ -0,0 +1,163 @@
> [...]
> +  meta = {
> +    changelog = "https://actualbudget.org/docs/releases";
> +    description = "Super fast privacy-focused app for managing your finances";
> +    homepage = "https://actualbudget.org/";
> +    mainProgram = "actual";
> +    license = lib.licenses.mit;
> +    # I don't have a GUI Mac, so I am not confident in my ability to support darwin
> +    platforms = with lib.platforms; linux;

```suggestion
    platforms = [
      "x86_64-linux"                                                                                                                                                                                                         
      "aarch64-linux"                                                                                                                                                                                                        
    ];
```
