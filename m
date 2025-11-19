From: "zoriya" <zoriya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telepresence2: require systemwide iptables to work
Date: Wed, 19 Nov 2025 21:22:00 +0000
Message-ID: <463295.c3554684354@nixpkgs.nixlore.dev>
In-Reply-To: <463295@nixpkgs.nixlore.dev>
References: <463295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463295#issuecomment-3554684354
X-GitHub-Login: zoriya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that `programs.fuse.userAllowOther` also needs to be set to `true` for mounts to work.
