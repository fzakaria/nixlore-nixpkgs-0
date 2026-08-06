From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cliproxyapi: init at 7.2.146
Date: Thu, 06 Aug 2026 17:22:48 +0000
Message-ID: <532540.rc3730775518@nixpkgs.nixlore.dev>
In-Reply-To: <532540.patch.23600640ccea@nixpkgs.nixlore.dev>
References: <532540@nixpkgs.nixlore.dev> <532540.patch.23600640ccea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532540#discussion_r3730775518
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/cliproxyapi.md b/nixos/modules/services/misc/cliproxyapi.md
> @@ -0,0 +1,55 @@
> [...]
> +}
> +```
> +
> +Then request an authentication URL for the desired provider and open it in a browser:
> +
> +```bash
> +curl -H "Authorization: Bearer <management-key>" \
> +  http://127.0.0.1:8317/v0/management/anthropic-auth-url

This didn't work for me because the redirect after Codex auth didn't have the correct address. Maybe logging in with Claude works, but I don't have that

Instead, I just found a button in the GUI
