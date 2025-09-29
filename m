From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.05] netbird-dashboard: 2.9.0 -> 2.17.0
Date: Mon, 29 Sep 2025 12:19:23 +0000
Message-ID: <446533.c3346633234@nixpkgs.nixlore.dev>
In-Reply-To: <446533@nixpkgs.nixlore.dev>
References: <446533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446533#issuecomment-3346633234
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are we sure this is safe to backport? I don't think the lates `netbird-management` package updates have been backported so I kinda fear this might lead to inconsistencies with the backend.

Other than that looks good to me.
