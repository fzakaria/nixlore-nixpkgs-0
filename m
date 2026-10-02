From: "feathecutie" <feathecutie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: fix argument list too long errors
Date: Fri, 02 Oct 2026 13:47:05 +0000
Message-ID: <548791.c5953794242@nixpkgs.nixlore.dev>
In-Reply-To: <548791@nixpkgs.nixlore.dev>
References: <548791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548791#issuecomment-5953794242
X-GitHub-Login: feathecutie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gcc also compiles fine for me with this patch on x86_64-linux, and it also manages to correctly compile a bunch of libraries.
Am planning to test this patch on the packages that were actually failing for me without it, but not sure how to do this without rebuilding *all* dependencies because of changed gcc
