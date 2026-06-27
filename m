From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lore, nixos/loreserver, nixosTests.loreserver: init at 0.8.4
Date: Sat, 27 Jun 2026 15:51:01 +0000
Message-ID: <532842.c4818931497@nixpkgs.nixlore.dev>
In-Reply-To: <532842@nixpkgs.nixlore.dev>
References: <532842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532842#issuecomment-4818931497
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The biggest issue with not splitting is build time for people who don't/can't use the cache;
as the `loreserver` build pulls in massive build-time dependencies like S3 client/dynamodb etc, and the other way for the client, building both client + server together is counter productive when most people only need one or the other (server to host a Lore instance on headless machine, and client/cli to connect to it from another host)
