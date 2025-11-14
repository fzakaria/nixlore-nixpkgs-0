From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.linkedLists: init
Date: Fri, 14 Nov 2025 13:05:05 +0000
Message-ID: <452088.c3532635874@nixpkgs.nixlore.dev>
In-Reply-To: <452088@nixpkgs.nixlore.dev>
References: <452088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452088#issuecomment-3532635874
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any thoughts on something like creating a balanced binary tree (rope) and a fold-tree implementation (like https://hal.science/hal-04580379/document)?

Alternatively, thoughts on using the Scott encoding of lists if you need O(1) eliminators? IIRC attribute sets are fairly expensive and there’s no special case for them like with small lists.
