From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: node_exporter: 1.10.2 fails to build due to wrong patch
Date: Mon, 15 Dec 2025 15:25:05 +0000
Message-ID: <464089.c3656242420@nixpkgs.nixlore.dev>
In-Reply-To: <464089@nixpkgs.nixlore.dev>
References: <464089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464089#issuecomment-3656242420
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure that this patch isn't being added by an overlay you have defined?

🤦‍♂️  indeed! Very sorry for the noise, had an overlay to work around https://github.com/prometheus/node_exporter/pull/3454 I totally forgot about.
