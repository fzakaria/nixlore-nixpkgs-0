From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: croc: Overwrite-confirmation bypass via a crafted "croc-stdin-" filename on receive
Date: Sat, 31 Oct 2026 14:52:05 +0000
Message-ID: <581354.c6544969687@nixpkgs.nixlore.dev>
In-Reply-To: <581354@nixpkgs.nixlore.dev>
References: <581354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581354#issuecomment-6544969687
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`master` is already fixed: upstream patched this in 11.5.2 (#562700) and `master` is on 11.5.5.

`release-26.05` is on 10.4.3, which is still affected. No 10.x release has the fix and the upstream commit does not apply to 10.x, so I opened [<this PR>](https://github.com/NixOS/nixpkgs/pull/581426) with an adapted patch instead of a bump to 11.x.

I'll close this once it has merged.
