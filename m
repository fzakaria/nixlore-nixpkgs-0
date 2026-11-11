From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: 26.10.0 -> 26.11.0
Date: Wed, 11 Nov 2026 02:50:47 +0000
Message-ID: <584170.c6785538175@nixpkgs.nixlore.dev>
In-Reply-To: <584170@nixpkgs.nixlore.dev>
References: <584170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584170#issuecomment-6785538175
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized that the fix for CVE-2026-107705 is actually in poppler 26.11.0 and not poppler 26.10.0, so I added the security label.

(The CVE fix was merged a few days after upstream released poppler 26.10.0, making it a bit confusing because you'd assume the October release contains a security fix for a CVE released in October, but no)
