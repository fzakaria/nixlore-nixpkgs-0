From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.httpx: only unset $SSL_CERT_FILE if path doesn't exist
Date: Wed, 10 Jun 2026 22:02:56 +0000
Message-ID: <530503.r4471922892@nixpkgs.nixlore.dev>
In-Reply-To: <530503@nixpkgs.nixlore.dev>
References: <530503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530503#pullrequestreview-4471922892
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified with a few examples where `$SSL_CERT_FILE` exists and where it doesn't that the updated setup hook correctly reflects the intended change: `SSL_CERT_FILE` should only be unset if `$SSL_CERT_FILE` doesn't exist.
- Verified that all of `python3{13,14}Packages.{httpx,prowlpy,pyreqwest,fastapi}` build on `x86-64-linux`

Thanks for following up on https://github.com/NixOS/nixpkgs/pull/518879!

Reviewed-by: thunze <thunze@users.noreply.github.com>
