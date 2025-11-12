From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] workflows: run build & check in the merge queue; never push to cachix in PRs
Date: Wed, 12 Nov 2025 14:08:43 +0000
Message-ID: <460726.c3522131080@nixpkgs.nixlore.dev>
In-Reply-To: <460726@nixpkgs.nixlore.dev>
References: <460726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460726#issuecomment-3522131080
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since workflows are pretty slow right now, I went through this again. These changes are rather mechanical, so I certainly don't expect to miss anything security-related here. The idea is simple: Just don't provide untrusted contexts the secrets we worry about.
