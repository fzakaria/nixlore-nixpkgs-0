From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: remove unused/explicit nettle dependency
Date: Wed, 09 Dec 2026 19:31:25 +0000
Message-ID: <599239.r6267716731@nixpkgs.nixlore.dev>
In-Reply-To: <599239@nixpkgs.nixlore.dev>
References: <599239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599239#pullrequestreview-6267716731
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I reviewed each item except the OCaml package as it is marked as broken.

All of the other packages either have a stable CA-drv store path across this patch, or I reviewed it under diffoscope and all the changes were reprodicibility issues like embedded store-paths and build-ids. 

Diffoscope reviewed: webkitgtk, gpclient, proxyauth
All of the others had stable CA paths.

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>
