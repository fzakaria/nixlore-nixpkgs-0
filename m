From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{gotrue,supafunc}: drop
Date: Sun, 08 Mar 2026 15:50:57 +0000
Message-ID: <497938.rc2902016248@nixpkgs.nixlore.dev>
In-Reply-To: <497938.patch.d8ca29fbe560@nixpkgs.nixlore.dev>
References: <497938@nixpkgs.nixlore.dev> <497938.patch.d8ca29fbe560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497938#discussion_r2902016248
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -221,6 +221,7 @@ mapAliases {
>    GitPython = throw "'GitPython' has been renamed to/replaced by 'gitpython'"; # Converted to throw 2025-10-29
>    google_api_python_client = throw "'google_api_python_client' has been renamed to/replaced by 'google-api-python-client'"; # Converted to throw 2025-10-29
>    googleapis_common_protos = throw "'googleapis_common_protos' has been renamed to/replaced by 'googleapis-common-protos'"; # Converted to throw 2025-10-29
> +  gotrue = throw "'gotrue' has been renamed to/replaced by 'supabase-auth'"; # Added 2026-03-08

```suggestion
  gotrue = throw "'gotrue' has been replaced by 'supabase-auth'"; # Added 2026-03-08
```
