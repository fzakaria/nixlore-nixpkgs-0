From: "zacharyarnaise" <zacharyarnaise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ly: add default session_log setting back
Date: Mon, 28 Sep 2026 09:16:04 +0000
Message-ID: <567529.r5336394552@nixpkgs.nixlore.dev>
In-Reply-To: <567529@nixpkgs.nixlore.dev>
References: <567529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567529#pullrequestreview-5336394552
X-GitHub-Login: zacharyarnaise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR!
`ly` creates the destination directory if it doesn't exist (https://codeberg.org/fairyglade/ly/commit/add7f25f0dd7c3df05ba1a1de418b896501591c9) so this should work nice with NixOS impermanence setups.

Before I can approve, do you think you could run NixOS tests?
