From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitlab: 18.11.7 -> 19.0.4
Date: Wed, 29 Jul 2026 15:54:13 +0000
Message-ID: <535595.c5120263587@nixpkgs.nixlore.dev>
In-Reply-To: <535595@nixpkgs.nixlore.dev>
References: <535595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535595#issuecomment-5120263587
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd backport this differently: Still using the `services.dockerRegistry` module with `database.enabled = lib.mkDefault false`. That should have less potential for breakage and is supported by GitLab (likely until 26.05 is EOL)
