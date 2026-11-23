From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-hypervisor: add SEV-SNP support
Date: Mon, 23 Nov 2026 20:55:34 +0000
Message-ID: <590802.r6029373519@nixpkgs.nixlore.dev>
In-Reply-To: <590802@nixpkgs.nixlore.dev>
References: <590802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590802#pullrequestreview-6029373519
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't think these should be turned on by default for everyone. Upstream has them disabled by default and I'd prefer to follow them here. If you want a build with these, they should be optional and enabled by overrides.
