From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] python3: 3.13 -> 3.14
Date: Sat, 30 May 2026 10:17:53 +0000
Message-ID: <521373.c4582518549@nixpkgs.nixlore.dev>
In-Reply-To: <521373@nixpkgs.nixlore.dev>
References: <521373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521373#issuecomment-4582518549
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/PyFilesystem/pyfilesystem2 is unmaintained
https://github.com/adobe-type-tools/psautohint is archived

Luckily `psautohint` consumes `fs` via `fonttools.ufo` and the kind fonttools people removed their dependency on `fs`.
