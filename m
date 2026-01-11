From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scspell: enable tests, fix license
Date: Sun, 11 Jan 2026 17:18:20 +0000
Message-ID: <478873.c3735091605@nixpkgs.nixlore.dev>
In-Reply-To: <478873@nixpkgs.nixlore.dev>
References: <478873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478873#issuecomment-3735091605
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clean-up work and other minor changes are often omitted from the pull request (PR) title because they are not significant enough to warrant their own commit. Version changes and enabling tests are worth their own commit, whereas clean-up work is not. Clean, maintainable source code is as important as a clean, reasonable Git history. To be honest, you're messing up the Git history. The changes you made in your clean-up commit are important for the version change. Therefore, to put your work in a logical order, you'll need to combine your clean-up commit with the version change commit through squashing them together.
