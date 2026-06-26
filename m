From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuplot: enable bitmap terminals
Date: Fri, 26 Jun 2026 06:47:31 +0000
Message-ID: <533595.r4577225520@nixpkgs.nixlore.dev>
In-Reply-To: <533595@nixpkgs.nixlore.dev>
References: <533595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533595#pullrequestreview-4577225520
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi, welcome to nixpkgs! Thanks for contributing.
Diff looks good, have one proposed change to make the flag overridable. [Looks like](https://hydra.nixos.org/build/333015250) minc_widgets is failing to build for other reasons, so making this the default seems fine.
