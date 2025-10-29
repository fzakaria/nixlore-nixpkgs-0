From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flutter324: drop
Date: Wed, 29 Oct 2025 23:00:48 +0000
Message-ID: <456062.r3396745302@nixpkgs.nixlore.dev>
In-Reply-To: <456062@nixpkgs.nixlore.dev>
References: <456062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456062#pullrequestreview-3396745302
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested `ente-auth` and `rustdesk-flutter`, diff looks good, thanks!

Tiny nit: please reorder your commits, so that `flutter324: drop` is the last one to ensure packages like `rustdesk-flutter` don't break randomly for 2 commits.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
