From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.click: 8.1.8 -> 8.2.1
Date: Wed, 16 Jul 2025 22:53:35 +0000
Message-ID: <425929.c3081628700@nixpkgs.nixlore.dev>
In-Reply-To: <425929@nixpkgs.nixlore.dev>
References: <425929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425929#issuecomment-3081628700
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I would love some advice on how updates like this are usually handled!

It will be merged into the python-updates branch and Hydra will build all Python packages before python-updates is merged into staging. See https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#updating-packages-in-bulk-python-package-bulk-updates.
