From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ligolo-ng: 0.8.3 -> 0.9.1
Date: Wed, 19 Aug 2026 09:44:13 +0000
Message-ID: <541694.r4970744092@nixpkgs.nixlore.dev>
In-Reply-To: <541694@nixpkgs.nixlore.dev>
References: <541694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541694#pullrequestreview-4970744092
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The package builds successfully and is fully functional.

The reason the test is failing is that the upstream go cross-compilation is broken.
But this doesnt constitute a problem, as we only use the cross-compiled binaries to copy them to a windows machine, which can be done otherwise

LGTM!

Reviewed-by: Letgamer <Letgamer@users.noreply.github.com>
