From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mariadb: mark insecure
Date: Sun, 21 Jun 2026 20:44:00 +0000
Message-ID: <533963.c4763236302@nixpkgs.nixlore.dev>
In-Reply-To: <533963@nixpkgs.nixlore.dev>
References: <533963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533963#issuecomment-4763236302
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It spawns and manages its own mariadb instance in the background.

That sound like a bad idea to me. Don't you think it should have used sqlite to begin with?

Do you know if akonadi provides a way to migrate the data?
