From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vivaldi: when uaing a VPN vivaldi appears to require a build dependency on a font served by a site that blocks or limits VPNs
Date: Thu, 26 Nov 2026 11:58:05 +0000
Message-ID: <593420.c7191395174@nixpkgs.nixlore.dev>
In-Reply-To: <593420@nixpkgs.nixlore.dev>
References: <593420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/593420#issuecomment-7191395174
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is happening because the developer of UFAS fonts changed their licensing to require payment for any use of their fonts.

I don't think this is true. The URL we're downloading the font from is an archive.org copy from 2021, and the 429 error indicates the problem is simply archive.org rejecting the requests because it's either overloaded or it thinks the system that was attempting to download the fonts was making too many requests in quick succession.

I've just been able to download https://web.archive.org/web/20221006174450/https://dn-works.com/wp-content/uploads/2020/UFAS-Fonts/Symbola.zip without issue.
