From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] added-astm
Date: Sun, 16 Nov 2025 09:55:19 +0000
Message-ID: <462139.r3470012421@nixpkgs.nixlore.dev>
In-Reply-To: <462139@nixpkgs.nixlore.dev>
References: <462139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462139#pullrequestreview-3470012421
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some notes:
- Your buildPhase and nativeBuildInputs should be uncessary, this is handled by stdenv itself
- You are missing the pre and post runHook on the phases
- might be worth looking through https://github.com/NixOS/nixpkgs/blob/master/doc/hooks/installShellFiles.section.md#installshellcompletion-installshellfiles-installshellcompletion for some recommendations on shell completion

I'm not a committer, so I don't have a ton of power here, but it looks like this is a nearly brand new personal project? it may be a better fit to just manage within your own personal configuration
