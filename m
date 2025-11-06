From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.bloodyad: 2.1.21 -> 2.5.0 (includes fixes to dependencies)
Date: Thu, 06 Nov 2025 22:27:30 +0000
Message-ID: <457902.rc2501059250@nixpkgs.nixlore.dev>
In-Reply-To: <457902.patch.a090aa84b715@nixpkgs.nixlore.dev>
References: <457902@nixpkgs.nixlore.dev> <457902.patch.a090aa84b715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457902#discussion_r2501059250
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -224,6 +225,7 @@ mapAliases {
>    Kajiki = throw "'Kajiki' has been renamed to/replaced by 'kajiki'"; # Converted to throw 2025-10-29
>    keepkey_agent = throw "'keepkey_agent' has been renamed to/replaced by 'keepkey-agent'"; # Converted to throw 2025-10-29
>    Keras = throw "'Keras' has been renamed to/replaced by 'keras'"; # Converted to throw 2025-10-29
> +  kerberos-bad = throw "'kerberos-bad' has been renamed to/replaced by 'kerbad'"; # added 2025-11-06q

```suggestion
  kerberos-bad = throw "'kerberos-bad' has been renamed to/replaced by 'kerbad'"; # added 2025-11-06
```
