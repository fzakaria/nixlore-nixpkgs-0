From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bundled-common, bundlerEnv: always use `__structuredAttrs = true`
Date: Thu, 09 Jul 2026 03:35:30 +0000
Message-ID: <539805.c4921331597@nixpkgs.nixlore.dev>
In-Reply-To: <539805@nixpkgs.nixlore.dev>
References: <539805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539805#issuecomment-4921331597
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first nixpkgs-review result shows whether each `bundlerApp`-directly-dependent packages built.
 `schleuder` has already been failing on x86_64-linux and aarch64-linux on the `master` branch. This is not a regression of this PR.
