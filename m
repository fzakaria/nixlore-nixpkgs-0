From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/temporal: tests: Lower `temporal` command timeout to 1 minute
Date: Sun, 21 Dec 2025 17:21:09 +0000
Message-ID: <462916.c3679114019@nixpkgs.nixlore.dev>
In-Reply-To: <462916@nixpkgs.nixlore.dev>
References: <462916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462916#issuecomment-3679114019
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Figured out that the way to make the this test reliable (and prevent the gRPC confusion) - was to disable DHCP.

Pushed the new module version to #473024 and then this should be good to go.
