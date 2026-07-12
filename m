From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: move python modules to `pkgs/development/python-modules`
Date: Sun, 12 Jul 2026 21:18:10 +0000
Message-ID: <483858.c4952811511@nixpkgs.nixlore.dev>
In-Reply-To: <483858@nixpkgs.nixlore.dev>
References: <483858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483858#issuecomment-4952811511
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's remove maubot from `python3Packages` instead: https://github.com/NixOS/nixpkgs/pull/541202
It's not supposed to be imported as a module after all.
