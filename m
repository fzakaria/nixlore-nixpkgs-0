From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] partup: init at 3.0.0
Date: Tue, 30 Dec 2025 01:46:32 +0000
Message-ID: <451643.rc2652055997@nixpkgs.nixlore.dev>
In-Reply-To: <451643.patch.f2f9c23aa8dd@nixpkgs.nixlore.dev>
References: <451643@nixpkgs.nixlore.dev> <451643.patch.f2f9c23aa8dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451643#discussion_r2652055997
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/partup/package.nix b/pkgs/by-name/pa/partup/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    homepage = "https://github.com/phytec/partup";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [
> +      matthiasbeyer
> +      hemera
> +    ];
> +  };

```suggestion
  meta = {
    description = "System initialization program formatting and writing flash devices";
    homepage = "https://github.com/phytec/partup";
    license = lib.licenses.gpl3Only;
    platforms = lib.platforms.unix;
    maintainers = with lib.maintainers; [
      matthiasbeyer
      hemera
    ];
  };
```
