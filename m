From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs.pkgs.ghostel: fix build on darwin
Date: Tue, 23 Jun 2026 05:56:01 +0000
Message-ID: <534207.c4776125011@nixpkgs.nixlore.dev>
In-Reply-To: <534207@nixpkgs.nixlore.dev>
References: <534207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534207#issuecomment-4776125011
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW, I do not use this package. In general, I avoid using vibe-coded things when possible.

That's a valid concern.  I wonder if that nature is something that should be exposed somehow by the nixpkgs system, so that users can opt-out of known vibe-coded packages (similar to the non-free dimension).  OTOH, one could expect that many upstream projects may accept AI-generated contributions, so this would become a losing proposition over time, if not outright impractical to implement.
