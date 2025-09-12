From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lldap: create user and group
Date: Fri, 12 Sep 2025 10:12:58 +0000
Message-ID: <442324.r3215912797@nixpkgs.nixlore.dev>
In-Reply-To: <442324@nixpkgs.nixlore.dev>
References: <442324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442324#pullrequestreview-3215912797
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I’ll let @bendlas comment if they’re comfortable removing the DynamicUser setting and going this path. I don’t have good arguments for this or keeping the DynamicUser and using systemd’s credentials feature.
