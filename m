From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] engelsystem: 3.7.0 -> 3.7.1
Date: Fri, 02 Oct 2026 14:15:52 +0000
Message-ID: <569211.r5392859195@nixpkgs.nixlore.dev>
In-Reply-To: <569211@nixpkgs.nixlore.dev>
References: <569211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569211#pullrequestreview-5392859195
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ok, the NixOS test failure seems to be a preexisting issue, not sure when that broke. The relevant lines mangle a CSRF token somehow and HTTP 419 would indicate that somehow the token ended up invalid, perhaps the token format changed in some way that broke the processing code in the test?

Considering the security implications, I'd say we go ahead with the update anyways and try to fix the NixOS test independently.

Thanks for the PR!

Reviewed-by: hesiod <hesiod@users.noreply.github.com>
