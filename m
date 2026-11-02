From: "bitbloxhub" <bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xray: 26.9.9 -> 26.10.31
Date: Mon, 02 Nov 2026 19:27:47 +0000
Message-ID: <576986.c6586429583@nixpkgs.nixlore.dev>
In-Reply-To: <576986@nixpkgs.nixlore.dev>
References: <576986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576986#issuecomment-6586429583
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Simply setting `useSystemCA` to true in the infra/conf package is sufficient; there is no need to completely remove the implementation.
> This also provides users with more flexibility.

If you read https://github.com/NixOS/nixpkgs/issues/576475, we really do want to completely remove _any and all_ embedded CA certs.

> The releases for xtls/xray-rules-dat will only be retained for the last seven days, as data from older versions has no value.

They provide lots of value, as we need to be able to fetch rules with stable hashes.
