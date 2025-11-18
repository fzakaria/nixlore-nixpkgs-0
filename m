From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.11] python3Packages.httpcore: remove unused dependencies
Date: Tue, 18 Nov 2025 17:53:13 +0000
Message-ID: <462514.c3548871042@nixpkgs.nixlore.dev>
In-Reply-To: <462514@nixpkgs.nixlore.dev>
References: <462514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462514#issuecomment-3548871042
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's very much true. I had expected this to only happen on the very first commit of the new staging branch, but it must be something different. It's probably related to the fact that... there is no `release-25.11` branch, yet. That confuses the script. Will look into it.
