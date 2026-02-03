From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] python314 failures
Date: Tue, 03 Feb 2026 09:11:41 +0000
Message-ID: <475732.c3840052603@nixpkgs.nixlore.dev>
In-Reply-To: <475732@nixpkgs.nixlore.dev>
References: <475732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475732#issuecomment-3840052603
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient Found a few more failures while reviewing #486380:

- python314Packages.python-heatclient
- python314Packages.python-magnumclient
- python314Packages.python-neutronclient
- python314Packages.python-octaviaclient
- python314Packages.python-openstackclient
- python314Packages.python-troveclient

Haven't dug into it much, but `python-openstackclient` seems to be the actual failure with all the others depending on it: https://hydra.nixos.org/build/320764559
