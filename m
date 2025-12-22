From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/scion: remove activation script
Date: Mon, 22 Dec 2025 15:37:44 +0000
Message-ID: <473319.c3682602592@nixpkgs.nixlore.dev>
In-Reply-To: <473319@nixpkgs.nixlore.dev>
References: <473319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473319#issuecomment-3682602592
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You mean that we need to test this with an old version of some package?

I mean, the extra assertions in the VM test ensure that all the nodes have the symlink set up as before, would that not be sufficient reassurance that things will still work as before?
