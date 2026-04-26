From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.formats.toml: strings are generated in single quotes, which isn't recognized by some programs
Date: Sun, 26 Apr 2026 07:59:10 +0000
Message-ID: <513610.c4321576868@nixpkgs.nixlore.dev>
In-Reply-To: <513610@nixpkgs.nixlore.dev>
References: <513610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513610#issuecomment-4321576868
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The output format change (seemingly mostly related to single/double quotes) also causes a lot of [test failures](https://github.com/nix-community/home-manager/pull/9174) in Home Manager. We can change our expected output files which should fix the tests (but of course won't do anything about programs not allowing single quotes). I'm reluctant to do this change, however, if we will change this again soon.
