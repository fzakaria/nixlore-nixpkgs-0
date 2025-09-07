From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmpi: 5.0.6 -> 5.0.8
Date: Sun, 07 Sep 2025 19:29:39 +0000
Message-ID: <439841.c3263991011@nixpkgs.nixlore.dev>
In-Reply-To: <439841@nixpkgs.nixlore.dev>
References: <439841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439841#issuecomment-3263991011
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> env.SOURCE_DATE_EPOCH is not needed.
> There is a hook in stdenv that set SOURCE_DATE_EPOCH

Fixed. Good to now that this is standard now.

I would not remove HOSTNAME though. It is only fixed to localhost as long as you are in sandbox build.

Btw.: I would not call <500 a "massive rebuild". A few hundred rebuilds are still harmless.
