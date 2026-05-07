From: "sigasigasiga" <sigasigasiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-copilot-cli: broken keychain support
Date: Thu, 07 May 2026 21:10:57 +0000
Message-ID: <516899.c4401175204@nixpkgs.nixlore.dev>
In-Reply-To: <516899@nixpkgs.nixlore.dev>
References: <516899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516899#issuecomment-4401175204
X-GitHub-Login: sigasigasiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When Copilot is run inside a `distrobox` container, the problem disappears and the NixOS keyring becomes available to the program.

Thus it seems to me that we need to build some FHS env for this program. After all, it's a proprietary program distributed in binary form. It's no wonder it behaves strangely when libraries are placed in odd locations. 

Unfortunately, I'm too inexperienced to implement it myself. Gotta play with LLMs to test the idea :)
