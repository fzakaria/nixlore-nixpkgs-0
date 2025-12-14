From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/akkoma: change type of extraStatic sources to types.pathInStore
Date: Sun, 14 Dec 2025 14:30:44 +0000
Message-ID: <470736.r3575435951@nixpkgs.nixlore.dev>
In-Reply-To: <470736@nixpkgs.nixlore.dev>
References: <470736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470736#pullrequestreview-3575435951
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`types.pathInStore` being a superset of `types.package` ensures that this change is fully backward‐compatible and breaks no existing configurations.

There is no good reason to force the use of top‐level store paths in my opinion.

Reviewed-by: illdefined <illdefined@users.noreply.github.com>
