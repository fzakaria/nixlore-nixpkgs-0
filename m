From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFromGitHub: converge arguments that determines `useFetchGit`
Date: Wed, 24 Dec 2025 23:38:57 +0000
Message-ID: <456226.c3690614363@nixpkgs.nixlore.dev>
In-Reply-To: <456226@nixpkgs.nixlore.dev>
References: <456226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456226#issuecomment-3690614363
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you!

> I don't have a harness that's good enough at detecting FOD breaks to merge it myself.

Regrettably, I currently rely on post-merging complaints to detect out-of-test-coverage behavioral changes. The good news is that this PR causes zero rebuilds, which is a lot safer to merge.
