From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.replaceElemAt: init
Date: Wed, 07 Jan 2026 15:41:12 +0000
Message-ID: <477775.r3635497663@nixpkgs.nixlore.dev>
In-Reply-To: <477775@nixpkgs.nixlore.dev>
References: <477775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477775#pullrequestreview-3635497663
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Seems lgtm to me. 

This common operation is a bit hard to do in a way that doesn't create many list copies. 

Can you also add some tests in lib/tests/misc.nix ?
