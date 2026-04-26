From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cryptography: 46.0.7 -> 47.0.0
Date: Sun, 26 Apr 2026 08:27:22 +0000
Message-ID: <513205.r4176711554@nixpkgs.nixlore.dev>
In-Reply-To: <513205@nixpkgs.nixlore.dev>
References: <513205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513205#pullrequestreview-4176711554
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- This also resolves [CVE-2026-39892](https://nvd.nist.gov/vuln/detail/CVE-2026-39892) for us
- Verified that all of `python3{13,14}Packages.{cryptography{,.vectors},certbot}` build on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
