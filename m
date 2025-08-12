From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mqtt-exporter: 1.7.0 -> 1.8.1-1
Date: Tue, 12 Aug 2025 07:04:02 +0000
Message-ID: <432469.c3177974125@nixpkgs.nixlore.dev>
In-Reply-To: <432469@nixpkgs.nixlore.dev>
References: <432469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432469#issuecomment-3177974125
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built (at least root of) failing ones individually because I suspect some of test failures are just my machine no having enough memory or too parallel jobs or someting.

- glances -- built
- flask-dramatiq -- failed to build on 3.12 and 3.13
- jupyter-server -- built on 3.12 and 3.13
- prometheus-flask-exporter -- failed to build on 3.12 and 3.13
