From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dotnetCorePackages.sdk_10_0
Date: Wed, 06 Aug 2025 12:26:41 +0000
Message-ID: <430989.c3159959968@nixpkgs.nixlore.dev>
In-Reply-To: <430989@nixpkgs.nixlore.dev>
References: <430989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430989#issuecomment-3159959968
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if this is related, but I get this failure when building, both in unstable and with the PR branch:

@michaelhthomas I believe I've seen this happen on hydra, but I've never been able to reproduce it locally.  It would be great to get more info.  Can you get the core dump?

It might also be useful to get `artifacts/log/prep-remove-binaries.binlog` either from a dev shell (if you can reproduce it there), or from `--keep-failed`.

The only interesting nix-daemon config I have on my system is `TMPDIR=/var/tmp` which I use because my `/tmp/` is too small to build some things (including dotnet).  Is there any chance you're out of space wherever it's building?
