From: "joaosreis" <joaosreis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clickhouse-sqlalchemy: init at 0.3.2-unstable-2025-11-24
Date: Mon, 28 Sep 2026 14:27:44 +0000
Message-ID: <560830.rc4123332752@nixpkgs.nixlore.dev>
In-Reply-To: <560830.rc4115826156@nixpkgs.nixlore.dev>
References: <560830@nixpkgs.nixlore.dev> <560830.rc4115826156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560830#discussion_r4123332752
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/clickhouse-sqlalchemy.nix b/nixos/tests/clickhouse-sqlalchemy.nix

IMO there aren´t meaningful tests upstream that do not rely on having a clickhouse server running. The alternative would be not to run tests at all for this package.
