From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: fix Python discovery when cross compiling
Date: Wed, 14 Oct 2026 09:02:41 +0000
Message-ID: <572620.c6164780329@nixpkgs.nixlore.dev>
In-Reply-To: <572620@nixpkgs.nixlore.dev>
References: <572620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572620#issuecomment-6164780329
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also prefer the current `pythonOnBuildForHost` solution. Patching cmake files sometimes is a necessary evil but also introduces extra maintenance work (i.e.,. the patch will break or not apply anymore at a later point, preventing auto updates etc.).
Submitting the patch upstream with `rdma-core` is the better solution in this case.
