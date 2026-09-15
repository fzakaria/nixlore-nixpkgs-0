From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/printers: collect provisioning into CUPS' `ExecStartPost`
Date: Tue, 15 Sep 2026 08:41:05 +0000
Message-ID: <558981.rc4013677758@nixpkgs.nixlore.dev>
In-Reply-To: <558981.rc4012547151@nixpkgs.nixlore.dev>
References: <558981@nixpkgs.nixlore.dev> <558981.rc4012547151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558981#discussion_r4013677758
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -360,84 +278,141 @@ in
> [...]
> -              (attrMap enableClass)
> -              concatLines
> -            ];
> -          in
> -          ''
> -            #### CLASS DEFINITIONS ####
> -            ${classDefs}
> +            getPrinters =

Moved most of the refactoring and formatting to a separate commit up front. It should be possible to tick off the checkbox for this commit in the "Files changed" pane.
