From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mariadb: mark insecure
Date: Sun, 21 Jun 2026 23:49:33 +0000
Message-ID: <533963.c4763671351@nixpkgs.nixlore.dev>
In-Reply-To: <533963@nixpkgs.nixlore.dev>
References: <533963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533963#issuecomment-4763671351
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a migration tool that exists, [Docs](https://userbase.kde.org/Akonadi#How_do_I_switch_from_MySQL/PostgreSQL_to_SQLite?).
An idea is to be switched to PostgreSQL, then using a rc file, specify a PostgreSQL service that would have be started externally if this tool is used.
