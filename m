From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_10: 10.28.0 -> 10.30.0
Date: Wed, 18 Feb 2026 07:38:25 +0000
Message-ID: <488068.c3919200565@nixpkgs.nixlore.dev>
In-Reply-To: <488068@nixpkgs.nixlore.dev>
References: <488068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488068#issuecomment-3919200565
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since prisma doesn't build with newer pnpm, I don't have the time to find what causes it and how to fix it, and pnpm is getting more and more outdated in nixpkgs, I propose to just pin pnpm to an older version for prisma. Hopefully no or not too many out of tree packages will be affected.
