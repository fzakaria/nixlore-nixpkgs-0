From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: minor updates
Date: Tue, 10 Nov 2026 08:50:59 +0000
Message-ID: <586000.c6763102198@nixpkgs.nixlore.dev>
In-Reply-To: <586000@nixpkgs.nixlore.dev>
References: <586000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586000#issuecomment-6763102198
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebuilds are a tad higher than last time, because I included an update to `postgresql_19` (rc2) as well. So this adds another set of all these extensions.

Of course, I could open separate PRs for each package, giving us much lower rebuild counts, and then merge them to master directly. Or.. I could just merge this as-is...
