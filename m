From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Use master to speedup fetch
Date: Mon, 30 Nov 2026 11:20:58 +0000
Message-ID: <594018.r6111243947@nixpkgs.nixlore.dev>
In-Reply-To: <594018@nixpkgs.nixlore.dev>
References: <594018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594018#pullrequestreview-6111243947
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`--progress` is the default if stderr is connected to a terminal. I don't think it's worth including that explicitly. At best, it's unnecessary. At worst it'll cause confusion or result in someone's logs getting spammed with control characters.

Otherwise definitely an improvement. Thank you!
