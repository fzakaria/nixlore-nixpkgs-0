From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloudPackages.apps.onlyoffice: 10.2.0 -> 10.1.2
Date: Wed, 23 Sep 2026 07:50:43 +0000
Message-ID: <566003.c5791122047@nixpkgs.nixlore.dev>
In-Reply-To: <566003@nixpkgs.nixlore.dev>
References: <566003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566003#issuecomment-5791122047
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it actually safe to go back to an older version?

I'm fairly sure it is: the onlyoffice nextcloud 'app' is only the 'glue' to integrate onlyoffice in nextcloud, most of the 'actual' code lives in the onlyoffice-documentserver package and its dependencies. (I maintain the onlyoffice-documentserver nix package)
