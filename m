From: "Meo597" <Meo597@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xray: 26.9.9 -> 26.10.31
Date: Mon, 02 Nov 2026 19:24:02 +0000
Message-ID: <576986.c6586332461@nixpkgs.nixlore.dev>
In-Reply-To: <576986@nixpkgs.nixlore.dev>
References: <576986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576986#issuecomment-6586332461
X-GitHub-Login: Meo597
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simply setting `useSystemCA` to true in the infra/conf package is sufficient; there is no need to completely remove the implementation.
This also provides users with more flexibility.

The releases for xtls/xray-rules-dat will only be retained for the last seven days, as data from older versions has no value.
