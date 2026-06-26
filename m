From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rift: init at 0.4.3
Date: Fri, 26 Jun 2026 06:22:40 +0000
Message-ID: <535471.c4806905074@nixpkgs.nixlore.dev>
In-Reply-To: <535471@nixpkgs.nixlore.dev>
References: <535471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535471#issuecomment-4806905074
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As your copilot review points out, this is missing both a license and a maintainer, and given that it seems you did not read the CONTRIBUTING.md or pkgs/README.md, I doubt that you are responsibly following the AI policy.

For the actual code, [versionCheckHook](https://github.com/NixOS/nixpkgs/blob/master/doc/hooks/versionCheckHook.section.md) does the same thing as your test, and you don't need a `lib.optionals` if the only platform supported is darwin
