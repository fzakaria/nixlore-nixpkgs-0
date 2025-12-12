From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] knot-resolver_6: various fixes and improvements (see individual commits)
Date: Fri, 12 Dec 2025 18:38:24 +0000
Message-ID: <468844.c3647686073@nixpkgs.nixlore.dev>
In-Reply-To: <468844@nixpkgs.nixlore.dev>
References: <468844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468844#issuecomment-3647686073
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I realize that maybe it's also not ideal to expose the non-manager package, especially as the naming will make you more likely to touch `knot-resolver_6` than `knot-resolver-manager_6`.  Upstream is really trying to make people only use the whole thing, i.e. the `knot-resolver` binary coming from -manager, and the rest are just internal implementation details.
