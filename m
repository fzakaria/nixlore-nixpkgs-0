From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsi686Linux.openldap: test checks won't let it compile on x86_64
Date: Mon, 18 May 2026 08:45:56 +0000
Message-ID: <514113.c4475933729@nixpkgs.nixlore.dev>
In-Reply-To: <514113@nixpkgs.nixlore.dev>
References: <514113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514113#issuecomment-4475933729
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we revert openldap in nixpkgs to an older version until this issue is fixed?

As long as it causes less issues I think this is a good idea. I have to rebuild a lot of packages that uses this as a dep. I presume this is blocking a lot of user's updates or they are doing massive rebuilds like me.
