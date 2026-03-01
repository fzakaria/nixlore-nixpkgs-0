From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {nixos/,}light: drop
Date: Sun, 01 Mar 2026 13:13:35 +0000
Message-ID: <493773.rc2869010913@nixpkgs.nixlore.dev>
In-Reply-To: <493773.patch.cf1f82c0900e@nixpkgs.nixlore.dev>
References: <493773@nixpkgs.nixlore.dev> <493773.patch.cf1f82c0900e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493773#discussion_r2869010913
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
> @@ -235,6 +235,9 @@ in
>        "Atlassian software has been removed, as support for the Atlassian Server products ended in February 2024 and there was insufficient interest in maintaining the Atlassian Data Center replacements"
>      )
>      (mkRemovedOptionModule [ "services" "kippo" ] "The corresponding package was removed from nixpkgs.")
> +    (mkRemovedOptionModule [ "programs" "light" ]
> +      "The corresponding package was removed from nixpkgs due to being unmaintained upstream. brightnessctl and programs.acpilight offer replacements."

```suggestion
      "The corresponding package was removed from nixpkgs due to being unmaintained upstream. `brightnessctl` and `hardware.acpilight` offer replacements."
```
