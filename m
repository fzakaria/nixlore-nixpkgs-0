From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edbrowse: init at 3.8.15
Date: Sat, 28 Feb 2026 19:50:37 +0000
Message-ID: <495108.rc2867817409@nixpkgs.nixlore.dev>
In-Reply-To: <495108.patch.9327524b9217@nixpkgs.nixlore.dev>
References: <495108@nixpkgs.nixlore.dev> <495108.patch.9327524b9217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495108#discussion_r2867817409
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edbrowse/package.nix b/pkgs/by-name/ed/edbrowse/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +      --replace-fail "/usr/share/doc/edbrowse" "$out/share/doc/edbrowse"
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    homepage = "https://edbrowse.org/";
> +    description = "command line editor, browser, and mail client";

```suggestion
    description = "Command line editor, browser, and mail client";
```
