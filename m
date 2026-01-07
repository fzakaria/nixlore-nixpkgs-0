From: "jtv" <jtv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libpqxx: enable tests, enable structuredAttrs
Date: Wed, 07 Jan 2026 16:28:58 +0000
Message-ID: <476936.c3719699657@nixpkgs.nixlore.dev>
In-Reply-To: <476936@nixpkgs.nixlore.dev>
References: <476936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476936#issuecomment-3719699657
X-GitHub-Login: jtv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, the latest libpqxx tests check whether the database is in `SQL_ASCII` and if it is, skip those two characters that such a database can't handle.
