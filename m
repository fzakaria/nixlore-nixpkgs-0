From: "rebmit" <rebmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinny-unwrapped: 4.10.2 -> 4.10.3
Date: Sat, 21 Feb 2026 12:02:56 +0000
Message-ID: <491027.c3938677311@nixpkgs.nixlore.dev>
In-Reply-To: <491027@nixpkgs.nixlore.dev>
References: <491027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491027#issuecomment-3938677311
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We hit this again: updating `cinny-unwrapped` without updating `cinny-desktop` causes `cinny-desktop` to fail to build.

It might be worth adding a comment in `cinny-unwrapped` to remind contributors that `cinny-desktop` needs to be updated as well.

Fixed in https://github.com/NixOS/nixpkgs/pull/492738.
