From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFrom{GitHub, Codeberg, Gitea}: allow overriding function name
Date: Sun, 07 Jun 2026 05:28:01 +0000
Message-ID: <487838.c4641532598@nixpkgs.nixlore.dev>
In-Reply-To: <487838@nixpkgs.nixlore.dev>
References: <487838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487838#issuecomment-4641532598
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So would you prefer that PR instead?

I prefer either something like `providerName` (for `"GitHub"`), or something more meaningful, such as `constructorName` or `buildHelperName` (for "fetchFromGitHub"). `functionName` sounds a bit too generic.
