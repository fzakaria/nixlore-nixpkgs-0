From: "iskanred" <iskanred@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubridge: mark as Linux-only
Date: Tue, 20 Oct 2026 10:41:46 +0000
Message-ID: <573346.c6289069910@nixpkgs.nixlore.dev>
In-Reply-To: <573346@nixpkgs.nixlore.dev>
References: <573346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573346#issuecomment-6289069910
X-GitHub-Login: iskanred
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, we don't usually add an outdated version just to support a platform that upstream no longer supports. Is it easy to restore support for Darwin by introducing a simple, upstreamable patch? If not, it would be better to limit the platforms to Linux.

Thanks for the guidance. Restoring Darwin support appears to require more than a small patch: upstream removed the macOS-specific `nio_fusion_vmnet` backend and made Linux-specific components unconditional 😢 

I've updated the PR to restrict `meta.platforms` to Linux. The final diff is now a one-line metadata change, keeping version 1.2.3 and the existing update script unchanged.

AI disclosure: OpenAI Codex (GPT-6) assisted with the revision.
