From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-datauri: rename from datauri; fix pname
Date: Tue, 28 Jul 2026 21:47:40 +0000
Message-ID: <546693.rc3669414450@nixpkgs.nixlore.dev>
In-Reply-To: <546693.patch.b0326a57f3aa@nixpkgs.nixlore.dev>
References: <546693@nixpkgs.nixlore.dev> <546693.patch.b0326a57f3aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546693#discussion_r3669414450
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -169,6 +169,7 @@ mapAliases {
>    dataclasses-serialization = throw "'dataclasses-serialization' has been removed due to lack of upstream maintenance."; # added 2026-07-14
>    datashape = throw "'datashape' has been removed as it was unmaintained upstream"; # Added 2026-03-22
>    datatable = throw "'datatable' has been removed due to lack of upstream maintenance"; # added 2026-02-02
> +  datauri = warnAlias "'dateutil' has been renamed to by 'python-datauri'" python-datauri; # Added 2026-07-28

```suggestion
  datauri = warnAlias "'datauri' has been renamed to by 'python-datauri'" python-datauri; # Added 2026-07-28
```
