From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unixodbcDrivers.mariadb: 3.2.6 -> 3.2.8, adopt
Date: Sun, 06 Sep 2026 08:40:28 +0000
Message-ID: <508355.c5558092146@nixpkgs.nixlore.dev>
In-Reply-To: <508355@nixpkgs.nixlore.dev>
References: <508355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508355#issuecomment-5558092146
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Hmm this breaks `pkgsMusl.unixodbcDrivers.mariadb`. Seems like it doesn't like `execinfo.h` in `test/tap.h` and the NULL return in `driver/cppmini/class/ServerSidePreparedStatement.cpp `.
