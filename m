From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.customisation: performance tweaks for `lib.makeOverridable`
Date: Wed, 21 Oct 2026 11:49:04 +0000
Message-ID: <574245.r5599179024@nixpkgs.nixlore.dev>
In-Reply-To: <574245@nixpkgs.nixlore.dev>
References: <574245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574245#pullrequestreview-5599179024
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff looks good.

I checked how it handles the lambdas (built-in functions) and callable sets, and saw no problems.

We have tests for `lib.makeOverridable`, so good to go if the tree-wide evaluation comparison shows no meaningful changes.

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
