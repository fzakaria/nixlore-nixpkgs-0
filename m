From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gemini-cli: build bundle, 0.30.0 -> 0.31.0
Date: Wed, 25 Feb 2026 14:45:27 +0000
Message-ID: <493475.c3959744966@nixpkgs.nixlore.dev>
In-Reply-To: <493475@nixpkgs.nixlore.dev>
References: <493475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493475#issuecomment-3959744966
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have checked and indeed there are some differences in behavior:
* The most noticeable one is that the `gemini-cli` from master supports interactive shell commands (due to node-pty presence), and both `gemini-cli-bin` and `gemini-cli` from this PR do not.
* It looks like `gemini-cli` from master should also utilize system keychain for API key storage, but it does not work for me for some reason.

I'm just disappointed that we have to bring such a big closure when we only need like 5% of that.
