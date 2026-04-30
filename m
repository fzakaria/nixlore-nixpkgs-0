From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethtool: 6.19 -> 7.0
Date: Thu, 30 Apr 2026 17:56:53 +0000
Message-ID: <514855.r4207382690@nixpkgs.nixlore.dev>
In-Reply-To: <514855@nixpkgs.nixlore.dev>
References: <514855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514855#pullrequestreview-4207382690
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM.

From https://git.kernel.org/pub/scm/network/ethtool/ethtool.git/tree/NEWS?h=v7.0:

> Version 7.0 - Apr 28, 2026
	* Feature: support MSE display (--show-mse)
	* Feature: add 2 new link_ext_state names
	* Fix: fix index calculation in ixgbe register dump (-d)
	* Fix: cmis wavelength tolerance output (-m)
	* Fix: duplicate sfpid Active Cu compliance output (-m)
