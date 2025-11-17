From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init
Date: Mon, 17 Nov 2025 19:00:55 +0000
Message-ID: <462287.c3543425665@nixpkgs.nixlore.dev>
In-Reply-To: <462287@nixpkgs.nixlore.dev>
References: <462287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462287#issuecomment-3543425665
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Main changes compared to the previous PR:
- apply suggestions (mainly @06kellyjac 's and mine)
- add `enableLocalDB` option
- use type coercions in `env` options (eg. you can write `ALLOW_REGISTRATION = true` or `CONSOLE_JSON_STRING_LENGTH = 255` in nix with native types, rather than having to wrap them in a string)
- use `credentials` in tests
- make error messages a bit more verbose to help new new LibreChat and Nix users

This is ready for review but not for merge, there's at least a small TODO I want to address.
