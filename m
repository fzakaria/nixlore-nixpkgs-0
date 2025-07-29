From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox-{beta,devedition}-unwrapped: 141.0b9 -> 142.0b3
Date: Tue, 29 Jul 2025 04:52:54 +0000
Message-ID: <428458.c3130686928@nixpkgs.nixlore.dev>
In-Reply-To: <428458@nixpkgs.nixlore.dev>
References: <428458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428458#issuecomment-3130686928
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently Firefox 142 [will cause issues](https://hydra.nixos.org/eval/1817198?filter=firefox#tabs-now-fail) on *-darwin:
> SDK version "15.2" is too old. Please upgrade to at least 15.5. Try updating your system Xcode.

There's still time until the release (scheduled for August 19), though.  I think @booxter is the one most interested in FF on darwin?
