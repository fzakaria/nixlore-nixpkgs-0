From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskim: init at 0.3.0
Date: Fri, 28 Aug 2026 13:22:54 +0000
Message-ID: <557174.rc3880921403@nixpkgs.nixlore.dev>
In-Reply-To: <557174.patch.f89833ebf222@nixpkgs.nixlore.dev>
References: <557174@nixpkgs.nixlore.dev> <557174.patch.f89833ebf222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557174#discussion_r3880921403
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taskim/package.nix b/pkgs/by-name/ta/taskim/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  __structuredAttrs = true;
> +
> +  cargoHash = "sha256-38e+xrZNRwqDvOsgBkFL3mtff2UuPGtsp9vJLKfuy6s=";
> +
> +  meta = {
> +    description = "TUI Task Manager with vim-ish motions";
> +    homepage = "https://github.com/RohanAdwankar/taskim";
> +    license = with lib.licenses; [ mit ];

```suggestion
    license = lib.licenses.mit;
```
Since it's only one license, we can just keep it simple.
