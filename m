From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{autoUpgrade,switchable-system}: introduce the concepts of switch inhibitors and reboot triggers
Date: Sun, 04 Jan 2026 08:13:10 +0000
Message-ID: <473282.c3707853058@nixpkgs.nixlore.dev>
In-Reply-To: <473282@nixpkgs.nixlore.dev>
References: <473282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473282#issuecomment-3707853058
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I have been using this for months without many issues. I think a reboot is usually a good idea after a staging merge anyway, so that you're actually running the new binaries.

That being said, we can also remove the two derivations that we add by default in this PR so that people can decide for themselves to opt in to this behaviour.
