From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frugal: drop
Date: Sun, 21 Dec 2025 11:11:15 +0000
Message-ID: <472786.rc2637753398@nixpkgs.nixlore.dev>
In-Reply-To: <472786.patch.4aa3a92433a4@nixpkgs.nixlore.dev>
References: <472786@nixpkgs.nixlore.dev> <472786.patch.4aa3a92433a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472786#discussion_r2637753398
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -617,6 +614,7 @@ mapAliases {
>    freeimage = throw "freeimage was removed due to numerous vulnerabilities"; # Added 2025-10-23
>    freerdp3 = throw "'freerdp3' has been renamed to/replaced by 'freerdp'"; # Converted to throw 2025-10-27
>    freerdpUnstable = throw "'freerdpUnstable' has been renamed to/replaced by 'freerdp'"; # Converted to throw 2025-10-27
> +  frugal = throw "'frugal' was removed because upstream has been pulled"; # Converted to throw 2025-12-20

```suggestion
  frugal = throw "'frugal' was removed because upstream has been pulled"; # Added 2025-12-20
```
