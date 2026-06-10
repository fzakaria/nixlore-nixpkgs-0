From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-26.05 iteration 1 - 2026-06-06
Date: Wed, 10 Jun 2026 06:42:34 +0000
Message-ID: <528906.c4667313661@nixpkgs.nixlore.dev>
In-Reply-To: <528906@nixpkgs.nixlore.dev>
References: <528906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528906#issuecomment-4667313661
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that's mainly between the two upstreams (curl + lix).  It's unfortunate that `curl` is such a large rebuild.  For short-term, I guess the lix derivation would override the curl it uses to omit that patch?
