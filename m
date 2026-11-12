From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dep-scan: 6.3.0 -> 6.3.1
Date: Thu, 12 Nov 2026 08:09:03 +0000
Message-ID: <585383.r5871129371@nixpkgs.nixlore.dev>
In-Reply-To: <585383@nixpkgs.nixlore.dev>
References: <585383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585383#pullrequestreview-5871129371
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> ### `x86_64-linux`
> ❌ 1 package failed to build:
> 
>     * dep-scan.tests.dep-scan

This is the same failure we saw in https://github.com/NixOS/nixpkgs/pull/584909#issuecomment-6722337276. It would be great if you could convert the test into a runCommand here, @fabaff, but we can do this in a followup as well.

Reviewed-by: eljamm <eljamm@users.noreply.github.com>
