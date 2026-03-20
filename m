From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: 0.4.5 -> 0.5
Date: Fri, 20 Mar 2026 20:06:05 +0000
Message-ID: <501635.r3983815729@nixpkgs.nixlore.dev>
In-Reply-To: <501635@nixpkgs.nixlore.dev>
References: <501635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501635#pullrequestreview-3983815729
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing to notice is that 0.5 pince is starting to write /var/log/pince.log without an option to turn it off, which may or may not be desirable.

This is useful for upstream pince because they provide a wrapper script https://github.com/korcankaraokcu/PINCE/blob/668fc155f6029954f47dc8dfb467e7f8a5c53255/PINCE.sh so it can be launched without root and it will use pkexec to prompt user to escalate.

(We should probably include that, too)
