From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tests.fetchtorrent.{http,magnet}-link-rqbit
Date: Sat, 09 Aug 2025 13:14:13 +0000
Message-ID: <432001.c3170707950@nixpkgs.nixlore.dev>
In-Reply-To: <432001@nixpkgs.nixlore.dev>
References: <432001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432001#issuecomment-3170707950
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there, thanks for finding this issue.

I honestly believe it's best to simple flatten the output directly now, I honestly doubt there is more than 2 users of this feature. Especially since no-one else reported this until now.

I'm a maintainer of this package, and not even I have a use for its fetchtorrent functionality.

I wouldn't really treat this as a alternative valid outcome, more as a bug that went under the radar until now. 


TLDR: I'm pro hardcut, make the output flattened by default now, basically as a way to revert it to its old behaviour.
