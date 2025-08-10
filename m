From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_18: disable NUMA test-case
Date: Sun, 10 Aug 2025 11:42:10 +0000
Message-ID: <432495.rc2265244664@nixpkgs.nixlore.dev>
In-Reply-To: <432495.rc2265238082@nixpkgs.nixlore.dev>
References: <432495@nixpkgs.nixlore.dev> <432495.rc2265238082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432495#discussion_r2265244664
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/patches/no-relative-paths.patch b/pkgs/servers/sql/postgresql/patches/no-relative-paths.patch

Ergh, that was a dumb attempt to get psql in its own output and lying around since then in my checkout. Yes, will remove.
