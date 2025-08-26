From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] makeModulesClosure: Add allowEmpty to harden against modules vanishing
Date: Tue, 26 Aug 2025 22:48:57 +0000
Message-ID: <436304.r3157541421@nixpkgs.nixlore.dev>
In-Reply-To: <436304@nixpkgs.nixlore.dev>
References: <436304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436304#pullrequestreview-3157541421
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wording here seems off, unless we are calling packages the same thing as outputs. Maybe we could reword to say that this argument should be the output containing kernel modules, which just so happens to be the non-`out` output for kernels built by nixpkgs. The argument name `kernel` is obviously not too helpful either, but hasn't been for a while, at least since the introduction of the `modulesTree` option.
