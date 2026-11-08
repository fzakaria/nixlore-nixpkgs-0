From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eternal-terminal: 7.0.0 -> 7.1.1
Date: Sun, 08 Nov 2026 14:56:00 +0000
Message-ID: <583310.c6723005835@nixpkgs.nixlore.dev>
In-Reply-To: <583310@nixpkgs.nixlore.dev>
References: <583310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583310#issuecomment-6723005835
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These two tests still fail on Darwin (might have built fine on your machine locally due to different sandbox settings):
 - `et-test.PipeUserTerminal keeps binary stdout and stderr separate`
 - `et-test.PseudoUserTerminal bounds HUP-ignoring shell termination` (due to timeout)
