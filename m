From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Draft: nginx: build dynamic modules outside of pkgs.nginx
Date: Wed, 21 Oct 2026 11:53:38 +0000
Message-ID: <576042.c6315254361@nixpkgs.nixlore.dev>
In-Reply-To: <576042@nixpkgs.nixlore.dev>
References: <576042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576042#issuecomment-6315254361
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In all fairness, the other benefit is that nginx-otel works at all now, IIRC this never worked as static module.

That being said, I believe we should go down the dynamic route, I'm just unsure whether we'll really want to do the messy status-quo of recycling a configured source-tarbal for that all the time :/
