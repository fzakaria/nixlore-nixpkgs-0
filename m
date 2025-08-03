From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems, windows: Add MinGW tuple
Date: Sun, 03 Aug 2025 06:00:03 +0000
Message-ID: <430184.c3147197696@nixpkgs.nixlore.dev>
In-Reply-To: <430184@nixpkgs.nixlore.dev>
References: <430184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430184#issuecomment-3147197696
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, just like none of them are musl. In practice this matters extremely little. We have to have _a_ default for a platform, but it's not difficult at all to use a different one.
