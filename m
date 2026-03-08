From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.colcon: 0.19.0 -> 0.20.1
Date: Sun, 08 Mar 2026 18:19:58 +0000
Message-ID: <497963.c4019718849@nixpkgs.nixlore.dev>
In-Reply-To: <497963@nixpkgs.nixlore.dev>
References: <497963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497963#issuecomment-4019718849
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use --symlink-install in almost all of my projects and having colon with this feature broken for python packages would be problematic for me. I don't use colcon from nixpkgs, so I don't want to block this, but it might be problematic for others too.

From the link you posted, there seem to be almost no progress in reimplementing this without setuptools. I'd rather help upstream with reimplementing it, but it seems it requires deep knowledge of python packaging, which I don't have.
