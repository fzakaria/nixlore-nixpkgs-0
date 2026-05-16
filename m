From: "pascalj" <pascalj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fmt_10: remove version
Date: Sat, 16 May 2026 15:31:36 +0000
Message-ID: <510648.c4467276111@nixpkgs.nixlore.dev>
In-Reply-To: <510648@nixpkgs.nixlore.dev>
References: <510648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510648#issuecomment-4467276111
X-GitHub-Login: pascalj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No particular rush, but I don't think it's that high a cost. Together with #510690, it would only need three patched packages to have one version of libfmt (the rest are all just updates).

Migrating these packages now hopefully makes future transitions easier. There are currently four libfmt versions in nixpkgs, with very few dependent packages on the older versions. I think there's some value in having just one version across all packages, but I don't have particularly strong feelings about that.
