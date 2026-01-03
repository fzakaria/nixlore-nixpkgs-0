From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] biome: added schema to build-result
Date: Sat, 03 Jan 2026 01:54:58 +0000
Message-ID: <476453.c3706593437@nixpkgs.nixlore.dev>
In-Reply-To: <476453@nixpkgs.nixlore.dev>
References: <476453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476453#issuecomment-3706593437
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with treefmt had nothing to do with the upstream version bump causing the schemas to be out of sync, as far as I know: the problem was that the content served at the schema URL had changed, even when the URL stayed the same.

The PR you linked above was reverted as part of #458791.

This may be a good idea still, but if it is, the treefmt hash issue doesn't have much to do with it.
