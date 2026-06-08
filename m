From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql: 17 -> 18
Date: Mon, 08 Jun 2026 14:08:43 +0000
Message-ID: <523786.c4649827476@nixpkgs.nixlore.dev>
In-Reply-To: <523786@nixpkgs.nixlore.dev>
References: <523786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523786#issuecomment-4649827476
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version test for `pgcopydb` currently fails because of the `-unstable-...` suffix, but I guess that's not too critical. This will be fixed automatically once there is a new release for it and we're updating to that.
