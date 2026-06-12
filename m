From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pnpm_10: 10.34.0 -> 10.34.4
Date: Fri, 12 Jun 2026 11:06:13 +0000
Message-ID: <525381.c4690593290@nixpkgs.nixlore.dev>
In-Reply-To: <525381@nixpkgs.nixlore.dev>
References: <525381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525381#issuecomment-4690593290
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added a release note entry. I'm not sure about backporting, but it sounds like it's getting more important as a security issue was found in pnpm 10 and 11.

What about building pnpm from source? We could apply patches it (e.g. remove this new integrity check at least from 26.05), I imagine we'd need an older pnpm version for bootstrapping, but haven't looked into how hard it is.
