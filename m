From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.harlequin-odbc: init at 0.4.0 and add flag
Date: Wed, 14 Oct 2026 15:13:53 +0000
Message-ID: <527799.rc4272639882@nixpkgs.nixlore.dev>
In-Reply-To: <527799.patch.dcddc57e1545@nixpkgs.nixlore.dev>
References: <527799@nixpkgs.nixlore.dev> <527799.patch.dcddc57e1545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527799#discussion_r4272639882
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/harlequin-odbc/default.nix b/pkgs/development/python-modules/harlequin-odbc/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    hash = "sha256-mDVsXrqswj2v814WXUSQ4eoQ3FkfqcsIJPQScrOdE/A=";
> +  };
> +
> +  build-system = [
> +    hatchling
> +  ];
> +
> +  dependencies = [

```suggestion
  pythonRemoveDeps = [
    # Reason for removing this dep.
    "harlequin"
  ];
  dependencies = [
```
