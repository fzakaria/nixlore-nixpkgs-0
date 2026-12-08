From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update nitrokey app2
Date: Tue, 08 Dec 2026 13:46:08 +0000
Message-ID: <598998.c7518932984@nixpkgs.nixlore.dev>
In-Reply-To: <598998@nixpkgs.nixlore.dev>
References: <598998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598998#issuecomment-7518932984
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would not do this, since upstream [warned](https://github.com/NixOS/nixpkgs/pull/539029#issuecomment-5918451143) us against it. I would wait for a new release and we've pinged them multiple times, but so far to no avail (there seems to be [some movement](https://github.com/Nitrokey/nitrokey-app2/issues/504) since a few minutes ago).

As you noticed, nitrokey-app2 is currently broken (#589850 which has still not been merged), until there is a new release by upstream.
