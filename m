From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] comet-gog_heroic: init at 0.2.0; comet-gog: refactor, add dummy-service passthru
Date: Fri, 15 Aug 2025 20:38:31 +0000
Message-ID: <434055.c3192678561@nixpkgs.nixlore.dev>
In-Reply-To: <434055@nixpkgs.nixlore.dev>
References: <434055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434055#issuecomment-3192678561
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some things that can't/shouldn't be migrated.

E.g. lots of packages have overrides, and have variants like helloFull, which is just the original package but with all optional flags toggled on.
And these variants can't *really* be migrated to by-name (I won't explain why, but I can if you want to)
