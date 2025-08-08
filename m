From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.05] matrix-authentication-service: 0.19.0 -> 0.20.0
Date: Fri, 08 Aug 2025 15:22:50 +0000
Message-ID: <431676.c3168293657@nixpkgs.nixlore.dev>
In-Reply-To: <431676@nixpkgs.nixlore.dev>
References: <431676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431676#issuecomment-3168293657
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Couldn't locate original commit hash in message of [3b2aee0](https://github.com/NixOS/nixpkgs/commit/3b2aee00c74ffaac4a8f10455aec065bd45fb98b).

This is IMHO partly justified since only a small fraction of the mentioned commit was backported. It does exist on master however, so the message is a bit misleading. I would prefer if we didn't mention the cherry pick in this case at all since the changes weren't backported completely.

Additionally, I'm unsure if we should wait to backport this because the whole commit is going to be backported anyway as mentioned in https://github.com/NixOS/nixpkgs/pull/421558#issuecomment-3121597471. /cc @niklaskorz
