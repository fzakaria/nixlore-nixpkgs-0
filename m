From: "autumnfoxy" <autumnfoxy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcamera: fix regression due to library paths change
Date: Wed, 23 Jul 2025 21:01:35 +0000
Message-ID: <427606.c3110161739@nixpkgs.nixlore.dev>
In-Reply-To: <427606@nixpkgs.nixlore.dev>
References: <427606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427606#issuecomment-3110161739
X-GitHub-Login: autumnfoxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was having issues with libcamera on my laptop and this fixed it (I added the repository to my flake inputs and applied an overlay to the libcamera package). Wireplumber was crashing before but now it loads with no issues.
