From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: fix Python discovery when cross compiling
Date: Tue, 13 Oct 2026 17:16:18 +0000
Message-ID: <572620.c6151099939@nixpkgs.nixlore.dev>
In-Reply-To: <572620@nixpkgs.nixlore.dev>
References: <572620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572620#issuecomment-6151099939
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a reason we aren't building the pyverbs integration? Are we perhaps going to build it in the future?
It looks like it makes sense to upstream the patch independently of this PR, but my approach would be that it's preferable to fix Python discovery properly here if there's a reasonable chance we might need it in the future.
