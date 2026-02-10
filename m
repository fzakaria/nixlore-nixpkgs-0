From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] various: refactor and move to pkgs/by-name
Date: Tue, 10 Feb 2026 18:06:15 +0000
Message-ID: <486114.r3780524452@nixpkgs.nixlore.dev>
In-Reply-To: <486114@nixpkgs.nixlore.dev>
References: <486114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486114#pullrequestreview-3780524452
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lilypond refactor is a slightly bigger change, I suggest splitting it up to multiple commits or even into a new PR.
`openlilylib-fonts` could be also moved to by-name, but not in this PR.

I tested the update scripts, otherwise looks good.
