From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OpenVPN: tidy systemd restart-after-sleep unit
Date: Sun, 19 Oct 2025 14:16:53 +0000
Message-ID: <450653.c3419702781@nixpkgs.nixlore.dev>
In-Reply-To: <450653@nixpkgs.nixlore.dev>
References: <450653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450653#issuecomment-3419702781
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to reiterate, but could you lowercase everything before `:`?

I believe the intention is to make it easy find back to commits that touch a module or package avoiding treewides without having to deal with so many differing patterns. In an ideal world `git log --grep nixos/openvpn` would give all relevant commits.

https://github.com/NixOS/nixpkgs/blob/master/nixos/README.md#commit-conventions
