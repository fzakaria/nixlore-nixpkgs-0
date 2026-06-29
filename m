From: "username-generic" <username-generic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: fix aapt errors in flake environments
Date: Mon, 29 Jun 2026 14:45:04 +0000
Message-ID: <528976.c4833829901@nixpkgs.nixlore.dev>
In-Reply-To: <528976@nixpkgs.nixlore.dev>
References: <528976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528976#issuecomment-4833829901
X-GitHub-Login: username-generic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just added the aforementioned extra assertion.

One additional question, though; what is the reasoning behind placing patches at `pkgs/development/compilers/flutter/patches`, as opposed to `pkgs/development/compilers/flutter/versions/<version>/patches`? I expect my patch to work on previous versions of the SDK as well, but I have only tested it against the latest one (`3_41`).
