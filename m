From: "YPares" <YPares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nushell: 0.106.1 -> 0.107.0, nushellPlugins.*: update
Date: Sun, 07 Sep 2025 14:25:46 +0000
Message-ID: <439871.c3263812900@nixpkgs.nixlore.dev>
In-Reply-To: <439871@nixpkgs.nixlore.dev>
References: <439871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439871#issuecomment-3263812900
X-GitHub-Login: YPares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Generally, every nushell update the plugins become incompatible.

Yep, and for this reason I was surprised to see other plugins being added here, besides the main ones maintained by the nushell team and released in sync with nushell. I don't see the point of adding them to nixpkgs if they are likely to become broken one month later.

> from what I've seen nobody is really doing that proactively at all

There are plans for improving plugins compat throughout several nushell version, but for now we have to live with that.
