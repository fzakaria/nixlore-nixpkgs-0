From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cupsd: hide desktop entry if webInterface is disabled
Date: Tue, 14 Apr 2026 15:20:16 +0000
Message-ID: <509993.rc3080553946@nixpkgs.nixlore.dev>
In-Reply-To: <509993.patch.bd3c472891b4@nixpkgs.nixlore.dev>
References: <509993@nixpkgs.nixlore.dev> <509993.patch.bd3c472891b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509993#discussion_r3080553946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
> @@ -251,6 +265,7 @@ in
>          default = true;
>          description = ''
>            Specifies whether the web interface is enabled.
> +          Also specifies the visibility of the "Manage Printing" desktop entry.

```suggestion
```
