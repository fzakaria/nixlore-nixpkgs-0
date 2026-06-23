From: "daylinmorgan" <daylinmorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildNimPackage: enable structuredAttrs by default
Date: Tue, 23 Jun 2026 11:42:05 +0000
Message-ID: <534352.c4778803518@nixpkgs.nixlore.dev>
In-Reply-To: <534352@nixpkgs.nixlore.dev>
References: <534352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534352#issuecomment-4778803518
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can of course change this in a future PR.

This is also how `nimble test` works be default, so I think it's sensible for the check phase.
If folks are doing something custom they'll have to modify it anyways.
