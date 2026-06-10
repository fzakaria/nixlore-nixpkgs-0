From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.8.0 -> 2.8.2
Date: Wed, 10 Jun 2026 12:14:25 +0000
Message-ID: <528526.c4670056255@nixpkgs.nixlore.dev>
In-Reply-To: <528526@nixpkgs.nixlore.dev>
References: <528526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528526#issuecomment-4670056255
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, the timing coincided that 26.05 has the last 2.7 (2.7.14) version, while unstable is on 2.8. That's why the backport failed.

However, Deno has [no extended support](https://docs.deno.com/runtime/fundamentals/stability_and_releases/) for old releases. Afaik the updates between 2.7.14 and 2.8.2 contain no major security fix. But when that happens, we either have to backport security patches or the updates to the latest release.
So we are IMO fine for now.
