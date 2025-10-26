From: "bbenno" <bbenno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 4.26.0 -> 4.27.0
Date: Sun, 26 Oct 2025 08:11:55 +0000
Message-ID: <452935.r3380512559@nixpkgs.nixlore.dev>
In-Reply-To: <452935@nixpkgs.nixlore.dev>
References: <452935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452935#pullrequestreview-3380512559
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I’ve successfully built and deployed the update to 4.27.0 of lego in our staging environment. In particular, the enhanced Hetzner Cloud DNS challenge support (upstream [issue](https://github.com/go-acme/lego/issues/2662) and [PR](https://github.com/go-acme/lego/pull/2663)) using the new Console API has been exercised end-to-end and functions as expected (record provisioning, challenge completion, and cleanup).

Unless there are objections, I’m happy for this to be merged.

Reviewed-by: bbenno <bbenno@users.noreply.github.com>
