From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coredns: 1.13.2 -> 1.14.1
Date: Thu, 22 Jan 2026 23:40:27 +0000
Message-ID: <480354.c3787338183@nixpkgs.nixlore.dev>
In-Reply-To: <480354@nixpkgs.nixlore.dev>
References: <480354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480354#issuecomment-3787338183
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like more tests failing due to their use of network. Their success are heavily dependent on the network stack on the CI-runner. Latest commit on this branch disabled the tests that seem to be failing on Hydra.
