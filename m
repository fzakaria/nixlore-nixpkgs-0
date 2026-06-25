From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freescout: init at 1.8.225
Date: Thu, 25 Jun 2026 17:16:08 +0000
Message-ID: <535307.rc3476279270@nixpkgs.nixlore.dev>
In-Reply-To: <535307.rc3475899042@nixpkgs.nixlore.dev>
References: <535307@nixpkgs.nixlore.dev> <535307.rc3475899042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535307#discussion_r3476279270
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/freescout/upgrade.nix b/nixos/tests/freescout/upgrade.nix
> @@ -0,0 +1,98 @@
> +# This tests checks, wether upgrading between versions works fine
> +# In the past, there have been releases that would require manual deletion of specific

Back when I wrote this, the cache files were spread to multiple locations. And I fear, this will come up again in the future.
