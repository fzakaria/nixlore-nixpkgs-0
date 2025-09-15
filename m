From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lldap: create user and group
Date: Mon, 15 Sep 2025 11:57:09 +0000
Message-ID: <442324.r3224167740@nixpkgs.nixlore.dev>
In-Reply-To: <442324@nixpkgs.nixlore.dev>
References: <442324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442324#pullrequestreview-3224167740
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Making the lldap user/group configurable can be reasonable, however, just forwarding the systemd option doesn't buy as much IMO. That's the reason I had pushed back previously [in a similar PR](https://github.com/NixOS/nixpkgs/pull/287873#discussion_r1488698297).

I'd rather see this as a documentation update, laying out the two variants with static users + external secrets file; and with dynamic users + systemd credentials.

I'm suspecting that this might yield a different set of option updates ...
