From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-compute-runtime: add intel-graphics-compiler to the ocloc rpath
Date: Thu, 29 Oct 2026 05:43:15 +0000
Message-ID: <580150.r5693368252@nixpkgs.nixlore.dev>
In-Reply-To: <580150@nixpkgs.nixlore.dev>
References: <580150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580150#pullrequestreview-5693368252
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Failures come from unified-memory-framework, which is broken on master and unrelated to this change; tested intel-compute-runtime (ocloc, OpenCL, Level Zero) on Arc Pro B70. LGTM

Reviewed-by: recutita <recutita@users.noreply.github.com>
