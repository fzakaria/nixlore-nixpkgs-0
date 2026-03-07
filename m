From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bentopdf: init at 1.15.4
Date: Sat, 07 Mar 2026 20:37:27 +0000
Message-ID: <477863.c4017298381@nixpkgs.nixlore.dev>
In-Reply-To: <477863@nixpkgs.nixlore.dev>
References: <477863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477863#issuecomment-4017298381
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's best to close this PR, because:
- the derivation does not build as is
- the package is already packaged (albeit older than this PR)
- the latest released version ([v2.4.1](https://github.com/alam00000/bentopdf/releases/tag/v2.4.1)) is newer than this PR

In any case it needs more work (e.g. to become `bentopdf: v1.11.2 -> v1.15.4` as you suggested), and we are not sure if the author is willing to do that. If they want, they can just reopen the PR after updating it or reopen a new one.
