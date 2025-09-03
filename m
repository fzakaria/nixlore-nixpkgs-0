From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mqtt-exporter: 1.7.0 -> 1.8.1-1
Date: Wed, 03 Sep 2025 08:51:42 +0000
Message-ID: <432469.c3248297714@nixpkgs.nixlore.dev>
In-Reply-To: <432469@nixpkgs.nixlore.dev>
References: <432469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432469#issuecomment-3248297714
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @fabaff, the prometheus-client is already at 0.22.1 in master, so right now the mqtt-exporter build is broken for me.

So from my understanding, if you rebase on master, then the nixos-review rebuilds should be small and this could get in as a build fix. What do you think?
