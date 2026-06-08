From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatbox: drop
Date: Mon, 08 Jun 2026 21:08:22 +0000
Message-ID: <525933.c4653565009@nixpkgs.nixlore.dev>
In-Reply-To: <525933@nixpkgs.nixlore.dev>
References: <525933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525933#issuecomment-4653565009
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this should be outright dropped from 26.05 through a backport, since this is insecure and it's still early in the cycle, or `meta.knownVulnerabilities` attribute added. Any thoughts?
