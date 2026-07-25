From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiro-cli: wrap in an FHS environment to fix the embedded bun
Date: Sat, 25 Jul 2026 21:25:28 +0000
Message-ID: <545426.r4780234501@nixpkgs.nixlore.dev>
In-Reply-To: <545426@nixpkgs.nixlore.dev>
References: <545426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545426#pullrequestreview-4780234501
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In that case, you should split the package into `kiro-cli-unwrapped` and `kiro-cli`, as is the usual pattern for these kinds of wrappers. Then the consumer can decide whether they will want the wrapped version or not. You can make the `kiro-cli` package still point to the unwrapped package on darwin if it really doesn't make any difference.
