From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immichframe: add version attribute
Date: Fri, 10 Jul 2026 09:20:31 +0000
Message-ID: <540097.c4933880909@nixpkgs.nixlore.dev>
In-Reply-To: <540097@nixpkgs.nixlore.dev>
References: <540097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540097#issuecomment-4933880909
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That npmDeps solution is cleaner, I agree. Usually that's the less painful way to deal with NPM dependencies because the updater will just eval that attribute naturally. (FWIW, we actually did that with Mattermost and split it into two derivations, that is perfectly possible with that method too)
