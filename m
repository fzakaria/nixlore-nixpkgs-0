From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chhoto-url: 7.5.5 -> 7.11.7
Date: Sun, 22 Nov 2026 14:22:29 +0000
Message-ID: <591716.c7080496485@nixpkgs.nixlore.dev>
In-Reply-To: <591716@nixpkgs.nixlore.dev>
References: <591716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591716#issuecomment-7080496485
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review! I changed the default of `CHHOTO_HEALTH_PORT` to `0` and switched to `lib.optionals` as suggested. The NixOS test now has a second node that runs with the default, so it checks that the service starts without the health server, while the existing node enables it on port 1729 and checks `/healthz`. I also squashed everything into one commit and filled in the PR template.
