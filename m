From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-burn: better cudaCapability selection
Date: Tue, 19 May 2026 02:18:08 +0000
Message-ID: <516450.c4483858203@nixpkgs.nixlore.dev>
In-Reply-To: <516450@nixpkgs.nixlore.dev>
References: <516450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516450#issuecomment-4483858203
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

People can specify just architecture feature sets, right? Like just 11.0a? And what about family feature sets (11.0f)? Is the root of the problem just that GPU-burn doesn’t support building for multiple capabilities, so you’re forced to choose one? If so, I can take a look at patching it.
