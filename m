From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portmod: 2.9.2 -> 2.9.1
Date: Sat, 15 Aug 2026 15:19:59 +0000
Message-ID: <549262.c5302877225@nixpkgs.nixlore.dev>
In-Reply-To: <549262@nixpkgs.nixlore.dev>
References: <549262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549262#issuecomment-5302877225
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This downgrade the package. 2.9.2 was released on Gitlab (as visible in the git history).

Taking a look at the commit between 2.9.1 and 2.9.2, there is some commit that add python3.14 support and some other small changes. Nothing that seems to warrant downgrading.

(If someone know of some reason to downgrade, please do tell me)

See also: https://github.com/NixOS/nixpkgs/pull/546576
