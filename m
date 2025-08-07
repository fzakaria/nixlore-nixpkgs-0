From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: Min Browser
Date: Thu, 07 Aug 2025 12:59:59 +0000
Message-ID: <431727.c3164090520@nixpkgs.nixlore.dev>
In-Reply-To: <431727@nixpkgs.nixlore.dev>
References: <431727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431727#issuecomment-3164090520
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Normally I'd post the "please package this yourself" onboarding message for people who haven't gotten the memo that we aren't taking on new package requests, but a browser has special security considerations that must be taken into account if we package this.

Notably, you [need a committer to maintain this browser in Nixpkgs](https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package). This is to ensure that the browser receives timely updates, as it is a security-critical component. If none of the 246 committers currently inducted into Nixpkgs use this browser, then it cannot be added to the repository.
