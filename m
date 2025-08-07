From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: fix in combination with __structuredAttrs
Date: Thu, 07 Aug 2025 17:41:52 +0000
Message-ID: <428430.c3165164302@nixpkgs.nixlore.dev>
In-Reply-To: <428430@nixpkgs.nixlore.dev>
References: <428430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428430#issuecomment-3165164302
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the issue does not appear to be related to `__structuredAttrs` itself, but due the pre-existing precedence issue that was fixed here because the `__structuredAttrs` change would have made it worse. I am investigating it but it could possibly take some time because postgresql builds a full LLVM.
