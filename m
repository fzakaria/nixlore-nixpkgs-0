From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages: don't set `preBuild` or `patches` to null
Date: Sat, 18 Oct 2025 06:22:02 +0000
Message-ID: <452898.c3417874842@nixpkgs.nixlore.dev>
In-Reply-To: <452898@nixpkgs.nixlore.dev>
References: <452898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452898#issuecomment-3417874842
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, @marienz, good to see you here!

I understand this came across in the context of [marienz/nix-doom-emacs-unstraightened](marienz/nix-doom-emacs-unstraightened), where you have to custom-build many packages to fit Doom’s pins, right? (extremely grateful user here, thank you!).

I’m fine with the PR as it is, although I think that in the long run we would be better off with the approach you suggested involving `lib.optionalString` and `lib.optionalAttrs`, since they afford a nice reusable pattern, that could be easily adopted for new additions to this file, and hence help keep it consistent over time.

Nevertheless, I’d like to ask @jian-lin to share his thoughts on this, especially since he authored the affected lines.
