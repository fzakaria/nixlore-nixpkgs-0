From: "TheWanderingCrow" <TheWanderingCrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mudlet: 4.17.2 -> 4.19.1
Date: Thu, 23 Oct 2025 16:45:33 +0000
Message-ID: <451846.c3438047628@nixpkgs.nixlore.dev>
In-Reply-To: <451846@nixpkgs.nixlore.dev>
References: <451846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451846#issuecomment-3438047628
X-GitHub-Login: TheWanderingCrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was a similar issue when I first opened my PR, it was building successfully for me with CMAKE 3.10 and 3.25.1

WITH_UPDATER=NO is already set but there was an issue with it still being compiled in the source
