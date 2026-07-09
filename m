From: "kolmodin" <kolmodin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcc: 0.309.1 -> 0.311.1
Date: Thu, 09 Jul 2026 20:25:51 +0000
Message-ID: <539623.c4929222560@nixpkgs.nixlore.dev>
In-Reply-To: <539623@nixpkgs.nixlore.dev>
References: <539623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539623#issuecomment-4929222560
X-GitHub-Login: kolmodin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My setup had issues with kvm, and also with regular sandboxing due to that it was a single user setup (not NixOS, just nix on another distro). With the sandbox missing, it did a fallback without the sandbox and the tests passed since it used my real network.
When I switched to multi user setup the sandbox was working and I reproduced the same three failures that you had. By skipping those tests the build once again worked for me.
With kvm enabled, I could also run the `evcc.tests.evcc` test.
