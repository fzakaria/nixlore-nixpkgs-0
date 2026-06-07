From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot_2_3: fix building of `withMySQL = true`
Date: Sun, 07 Jun 2026 18:25:54 +0000
Message-ID: <529130.c4643620678@nixpkgs.nixlore.dev>
In-Reply-To: <529130@nixpkgs.nixlore.dev>
References: <529130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529130#issuecomment-4643620678
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `checking for mysql_config... NO`

I think this can be fixed simply by adding `libmysqlclient` to `nativeBuildInputs`?
