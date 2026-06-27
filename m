From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_8, pnpm_9: mark insecure
Date: Sat, 27 Jun 2026 09:05:38 +0000
Message-ID: <535905.c4816280371@nixpkgs.nixlore.dev>
In-Reply-To: <535905@nixpkgs.nixlore.dev>
References: <535905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535905#issuecomment-4816280371
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if I understand it, do you mean that for each package depending on `pnpm_8` and `pnpm_9`, we should override pnpm to remove `meta.knownVulnerabilities` from them?

I think that's an acceptable thing to do for packages that are actually still maintained.
