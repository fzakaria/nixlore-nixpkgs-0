From: "timoschwarzer" <timoschwarzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moodle: update documentRoot path to /public
Date: Wed, 03 Jun 2026 12:16:18 +0000
Message-ID: <526393.c4612199531@nixpkgs.nixlore.dev>
In-Reply-To: <526393@nixpkgs.nixlore.dev>
References: <526393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526393#issuecomment-4612199531
X-GitHub-Login: timoschwarzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made an alternative PR #527493 that only conditionally applies the new document root to not break Moodle <5.1, and also fixes the plugin installation directory.
