From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] routersploit, python3Packages.threat9-test-bed: fixes
Date: Tue, 17 Mar 2026 22:05:38 +0000
Message-ID: <499454.rc2949791911@nixpkgs.nixlore.dev>
In-Reply-To: <499454.rc2949317623@nixpkgs.nixlore.dev>
References: <499454@nixpkgs.nixlore.dev> <499454.rc2949317623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499454#discussion_r2949791911
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/threat9-test-bed/asyncio-loop.patch b/pkgs/development/python-modules/threat9-test-bed/asyncio-loop.patch
> @@ -0,0 +1,32 @@
> [...]
> ++{
> ++    "python.testing.pytestArgs": [
> ++        "tests"
> ++    ],
> ++    "python.testing.unittestEnabled": false,
> ++    "python.testing.pytestEnabled": true
> ++}
> +\ No newline at end of file

Oops. Removed.
