From: "pseudocc" <pseudocc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipu7: init
Date: Mon, 12 Jan 2026 09:19:27 +0000
Message-ID: <479283.c3737577263@nixpkgs.nixlore.dev>
In-Reply-To: <479283@nixpkgs.nixlore.dev>
References: <479283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479283#issuecomment-3737577263
X-GitHub-Login: pseudocc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we know why this happens? Is upstream aware? I'd rather not ship downstream hacks for work that is being upstreamed.

This PR actually take advantage of my daily work on the Ubuntu OEM project, in Ubuntu we are using the out-of-tree module which is recommended by Intel. I am not the guy who have sync-ups with the Intel, so I don't know why.

This PR is just a workable version, we could retire this OOT module when the upstream module is ready.
