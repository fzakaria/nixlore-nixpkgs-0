From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctx7: init at 0.3.9
Date: Mon, 23 Mar 2026 21:51:52 +0000
Message-ID: <501343.c4113951507@nixpkgs.nixlore.dev>
In-Reply-To: <501343@nixpkgs.nixlore.dev>
References: <501343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501343#issuecomment-4113951507
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Use `platforms = lib.platforms.unix;` instead of `platforms = with lib.platforms; linux ++ darwin;`, as unix is the idiomatic alias for both in nixpkgs.

Changed it to `unix` now!
