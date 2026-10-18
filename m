From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/immich: grant postgres superuser to immich role
Date: Sun, 18 Oct 2026 12:52:33 +0000
Message-ID: <575596.c6250141886@nixpkgs.nixlore.dev>
In-Reply-To: <575596@nixpkgs.nixlore.dev>
References: <575596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575596#issuecomment-6250141886
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO this is not a good idea. This has a quite high exposure risk on shared PostgreSQL instances.
