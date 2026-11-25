From: "naderhaj" <naderhaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sculpin: add the real version number with `-V`
Date: Wed, 25 Nov 2026 09:39:16 +0000
Message-ID: <592617.r6055124172@nixpkgs.nixlore.dev>
In-Reply-To: <592617@nixpkgs.nixlore.dev>
References: <592617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592617#pullrequestreview-6055124172
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

built on `aarch64-darwin`
ran:
```
sculpin --help
Description:
  List commands

Usage:
  list [options] [--] [<namespace>]

Arguments:
  namespace                      The namespace name

Options:
      --raw                      To output raw command list
      --format=FORMAT            The output format (txt, xml, json, or md) [default: "txt"]
      --short                    To skip describing commands' arguments
  -h, --help                     Display help for the given command. When no command is given display help for the list command
  -q, --quiet                    Do not output any message
  -V, --version                  Display this application version
      --ansi|--no-ansi           Force (or disable --no-ansi) ANSI output
  -n, --no-interaction           Do not ask any interactive question
      --project-dir=PROJECT-DIR  The project directory. [default: "."]
  -e, --env=ENV                  The Environment name. [default: "dev"]
      --no-debug                 Switches off debug mode.
      --safe                     Enable safe mode (no bundles loaded, no kernel booted)
  -v|vv|vvv, --verbose           Increase the verbosity of messages: 1 for normal output, 2 for more verbose output and 3 for debug
``` ✅

Reviewed-by: naderhaj <naderhaj@users.noreply.github.com>
