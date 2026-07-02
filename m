From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyside6-qtads: fix build
Date: Thu, 02 Jul 2026 00:03:22 +0000
Message-ID: <509469.c4861011350@nixpkgs.nixlore.dev>
In-Reply-To: <509469@nixpkgs.nixlore.dev>
References: <509469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509469#issuecomment-4861011350
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like https://github.com/NixOS/nixpkgs/pull/502680 broke this PR before I even submitted it... learned my lesson to always fetch upstream before testing a PR :)

The fix involves upgrading both pyside6/shiboken6 and pyside6-qtads. Luckily there was a 5.0.0 of pyside6-qtads published recently which fixes some issues with the python stable abi.
