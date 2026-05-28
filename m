From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3: Move hooks defenitions to python-packages.nix
Date: Thu, 28 May 2026 17:13:15 +0000
Message-ID: <525245.c4566504221@nixpkgs.nixlore.dev>
In-Reply-To: <525245@nixpkgs.nixlore.dev>
References: <525245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525245#issuecomment-4566504221
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still, what is the difficulty that prevents current `hooks.nix` from being handled this way?

I don't want to insist on keeping `hooks.nix`, so I won't mind not being able to answer this question. The intention here is that hooks will be spliced correctly, just like any other attribute in `python3Packages`, just like how hooks are defined in `luaPackages` along with all other packages, and not "kept" away from splicing with the `kept` argument.
