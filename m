From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comrak: use system oniguruma
Date: Fri, 30 Oct 2026 14:57:51 +0000
Message-ID: <580991.r5714156200@nixpkgs.nixlore.dev>
In-Reply-To: <580991@nixpkgs.nixlore.dev>
References: <580991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580991#pullrequestreview-5714156200
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ok I'm pretty sure it's just statically linked. It might be a good idea to throw `RUSTONIG_DYNAMIC_LIBONIG=1` in the system library env vars to reduce binary sizes sometime

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>
