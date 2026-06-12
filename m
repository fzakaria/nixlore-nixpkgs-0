From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-vandelay: init at 1.0.2
Date: Fri, 12 Jun 2026 21:38:54 +0000
Message-ID: <530899.rc3406372237@nixpkgs.nixlore.dev>
In-Reply-To: <530899.patch.06a0e10bd7da@nixpkgs.nixlore.dev>
References: <530899@nixpkgs.nixlore.dev> <530899.patch.06a0e10bd7da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530899#discussion_r3406372237
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-vandelay/package.nix b/pkgs/by-name/st/stalwart-vandelay/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +      One-shot account migration and backup across JMAP, IMAP, CalDAV, CardDAV, WebDAV, ManageSieve, Maildir, Google Takeout and Microsoft Exchange.
> +    '';
> +    homepage = "https://github.com/stalwartlabs/vandelay";
> +    changelog = "https://github.com/stalwartlabs/vandelay/blob/${finalAttrs.src.tag}/CHANGELOG.md";
> +    license = [
> +      lib.licenses.mit
> +      lib.licenses.apsl20
> +    ];

```suggestion
    license = lib.licenses.OR [
      lib.licenses.mit
      lib.licenses.apsl20
    ];
```
