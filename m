From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: do not set server_host by default
Date: Wed, 10 Dec 2025 22:22:48 +0000
Message-ID: <469704.r3564736489@nixpkgs.nixlore.dev>
In-Reply-To: <469704@nixpkgs.nixlore.dev>
References: <469704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469704#pullrequestreview-3564736489
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm fine with removing the default so that people who don't set `server_host` don't see a warning in the web interface.
But I don't think the warnings make sense because I'm not sure that `server_host` will actually be removed upstream. See the discussion in the Matrix room.
