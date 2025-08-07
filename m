From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: fix in combination with __structuredAttrs
Date: Thu, 07 Aug 2025 19:25:57 +0000
Message-ID: <428430.c3165466341@nixpkgs.nixlore.dev>
In-Reply-To: <428430@nixpkgs.nixlore.dev>
References: <428430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428430#issuecomment-3165466341
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not even sure it is the same issue; the linked bug mentions the difference in flags for `compiler-rt-libc` which `libpq` does not build-depend on. So either this is a red herring or there are multiple issues.

Ah, I hadn't looked that close. I guess there are multiple issues then, and once `compiler-rt-libc` works, `postgresql` would hit the same issue that `libpq` has now.
