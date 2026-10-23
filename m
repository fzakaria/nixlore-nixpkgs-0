From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: x86_64-linux packages that have never built successfully on Hydra
Date: Fri, 23 Oct 2026 18:50:48 +0000
Message-ID: <566956.c6372356648@nixpkgs.nixlore.dev>
In-Reply-To: <566956@nixpkgs.nixlore.dev>
References: <566956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566956#issuecomment-6372356648
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Listing any `postgresql19Packages.*` here is pointless, they are entirely OK to be broken right now. PostgreSQL 19 is still not released, we still have beta4 here. Once the final release is out, we can start marking those packages as broken eventually, but right now it only adds churn. These build failures will start to resolves themselves automatically, once these extensions start to support the new version.

Makes sense. Thank you for the heads-up! I removed those entries from the tracking lists and added a note regarding that package set.
