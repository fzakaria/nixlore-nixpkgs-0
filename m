From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.emailthreads: drop
Date: Thu, 23 Apr 2026 19:28:29 +0000
Message-ID: <508866.rc3133280961@nixpkgs.nixlore.dev>
In-Reply-To: <508866.patch.ada612fe37ea@nixpkgs.nixlore.dev>
References: <508866@nixpkgs.nixlore.dev> <508866.patch.ada612fe37ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508866#discussion_r3133280961
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -191,6 +191,7 @@ mapAliases {
>    editdistance-s = throw "editdistance-s has been removed since it was added solely for the identity package, which has moved on to ukkonen"; # added 2025-08-04
>    elegy = throw "elegy has been removed because it has transitively been marked as broken since 2023."; # Added 2025-10-11
>    email_validator = throw "'email_validator' has been renamed to/replaced by 'email-validator'"; # Converted to throw 2025-10-29
> +  emailthreads = throw "emailthreads has been removed because the upstream repository was archived in 2024"; # Added 2026-04-09

```suggestion
  emailthreads = throw "'emailthreads' has been removed because the upstream repository was archived in 2024"; # Added 2026-04-09
```
