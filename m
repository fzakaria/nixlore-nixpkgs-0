From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scanservjs: use generic nodejs version
Date: Fri, 08 May 2026 14:43:09 +0000
Message-ID: <518019.c4407324099@nixpkgs.nixlore.dev>
In-Reply-To: <518019@nixpkgs.nixlore.dev>
References: <518019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518019#issuecomment-4407324099
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream seems to stick to old versions for development (nodejs 16 for UI development), breaking changes with latest nodejs should therefore be pretty unlikely (for now).

I would say the opposite. New versions might remove deprecated features. We should probably just bump to 24 and hope for the best.
