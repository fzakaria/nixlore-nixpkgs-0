From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/: fix various tests after #500271's dovecot changes
Date: Mon, 13 Apr 2026 10:14:41 +0000
Message-ID: <509499.c4235608051@nixpkgs.nixlore.dev>
In-Reply-To: <509499@nixpkgs.nixlore.dev>
References: <509499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509499#issuecomment-4235608051
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed a bunch of other tests that also incorporated dovecot

haven't touched `nixos/tests/prometheus-exporters.nix` yet, iirc dovecot exporter is part of dovecot since 2.4 so I'd need to spend some more time looking at that one to figure out how to migrate it
