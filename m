From: "jthulhu" <jthulhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fmd-server
Date: Thu, 02 Apr 2026 13:00:21 +0000
Message-ID: <505992.c4177708258@nixpkgs.nixlore.dev>
In-Reply-To: <505992@nixpkgs.nixlore.dev>
References: <505992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505992#issuecomment-4177708258
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MiniHarinn the update has already been merged in nixpkgs, see #502650.

@j0hax I cannot reproduce this issue locally:
```shell
$ cd nixpkgs
$ git co 1a5741a079d9214ded7e3b4cac5ecc9a13edf4a4
$ nix run .#fmd-server version
1.14.1
$
```
Furthermore, I actually run `fmd-server` in production without any issue.
