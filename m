From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rhttp: fix license
Date: Thu, 17 Sep 2026 12:48:18 +0000
Message-ID: <564170.c5714607918@nixpkgs.nixlore.dev>
In-Reply-To: <564170@nixpkgs.nixlore.dev>
References: <564170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564170#issuecomment-5714607918
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The packaged version is 9b7da3a0f7c2e35c9d326e7920ded15f806f8113. That is not the current main version.
See <https://github.com/1buran/rHttp/blob/9b7da3a0f7c2e35c9d326e7920ded15f806f8113/LICENSE>.

Your auto-detection seems to only look at the repo's current main/master branch instead of the exact version that is packaged in nixpkgs. Please fix this (or manually verify correctness yourself) before opening more license fix PRs.
