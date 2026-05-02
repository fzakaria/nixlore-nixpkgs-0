From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc16, gccgo16, gfortran16, gnat16: init at 16.1.0
Date: Sat, 02 May 2026 08:37:31 +0000
Message-ID: <515185.r4214747854@nixpkgs.nixlore.dev>
In-Reply-To: <515185@nixpkgs.nixlore.dev>
References: <515185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515185#pullrequestreview-4214747854
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me. The Ada packages likely require a bump to version 26, which I'll do in a separate PR. If you could add the infrastructure for the Algo64 backend, that'd be amazing, but happy to do it myself in #507407. Can ignore the ci warnings, there's already #515205 to add `__structuredAttrs` to gcc builds, which will fix it.

Reviewed-by: sempiternal-aurora <sempiternal-aurora@users.noreply.github.com>
