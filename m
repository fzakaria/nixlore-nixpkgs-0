From: "water-sucks" <water-sucks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bruno
Date: Wed, 31 Dec 2025 12:56:54 +0000
Message-ID: <475576.c3702162043@nixpkgs.nixlore.dev>
In-Reply-To: <475576@nixpkgs.nixlore.dev>
References: <475576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475576#issuecomment-3702162043
X-GitHub-Login: water-sucks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that it's failing to build the canvas dependency since Node 24 is being used.

[Upstream recommends using Node v22](https://github.com/usebruno/bruno/blob/71413b9154e7edfc240456c76414c40f13649d4d/contributing.md?plain=1#L42), so the easiest way to fix this is by setting that instead.

I did that in the linked PR.
