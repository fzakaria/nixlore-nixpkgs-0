From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: require GitHub handle (enforce via CI)
Date: Tue, 26 Aug 2025 11:49:42 +0000
Message-ID: <437085.c3223854060@nixpkgs.nixlore.dev>
In-Reply-To: <437085@nixpkgs.nixlore.dev>
References: <437085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437085#issuecomment-3223854060
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a step in the wrong direction, but given we'll likely not migrate off GitHub anytime soon, I guess we might as well increase our reliance in Microsoft's platform.

I feel exactly the same way. Also, making this a requirement or not doesn't change the practical relevance for a theoretical migration off of GitHub - if we were to do that, we'd need to migrate all these GitHub handles to *something* else anyway. This PR is not about "using more GitHub", but about making whatever the current primary (only!) channel for notifications is, a required thing. If we migrate, we'd make whatever the replacement for the github handle is, required.
