From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 6.6.0.4410 -> 6.6.5.5215
Date: Mon, 27 Oct 2025 11:20:54 +0000
Message-ID: <456016.c3450782896@nixpkgs.nixlore.dev>
In-Reply-To: <456016@nixpkgs.nixlore.dev>
References: <456016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456016#issuecomment-3450782896
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update needs `libGLU` as new dependency.  I'm not sure how strong that "need" is, but I guess adding it reduces the probability of having obscure and time-consuming bugs later.  So I did that by creating a [new pull request](https://github.com/NixOS/nixpkgs/pull/456163) that includes the commit of the pull request at hand.
