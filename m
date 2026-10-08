From: "BrockoliniMorgan" <BrockoliniMorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] cq-editor: init at 0.7.0
Date: Thu, 08 Oct 2026 09:49:16 +0000
Message-ID: <486070.c6057219524@nixpkgs.nixlore.dev>
In-Reply-To: <486070@nixpkgs.nixlore.dev>
References: <486070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486070#issuecomment-6057219524
X-GitHub-Login: BrockoliniMorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That issue looks like it corresponds to launching the terminal itself. Either way, I tried with other non-GPU-accelerated terminals and get the same issue. I believe it's probably due to mismatched nixpkgs versions between my system and the devShell's nixpkgs, so it might be fixed by rebasing your branch on master/unstable.
