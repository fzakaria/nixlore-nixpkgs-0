From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mvapich: 2.3.7 -> 4.1
Date: Sat, 27 Dec 2025 15:48:17 +0000
Message-ID: <474418.c3694054587@nixpkgs.nixlore.dev>
In-Reply-To: <474418@nixpkgs.nixlore.dev>
References: <474418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474418#issuecomment-3694054587
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since UCX also supports Omnipath, this is less about OP vs. IB and more about the backend(?). How well does MVAPICH/MPICH work with UCX and OP? If it works reasonably well, we could just go ahead and upgrade mvapich. 

> Interestingly MPICH works.

With UCX or libfabric backend?
