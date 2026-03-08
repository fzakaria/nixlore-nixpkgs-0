From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prefetch-npm-deps: support file: scheme for dependencies
Date: Sun, 08 Mar 2026 20:18:28 +0000
Message-ID: <484423.r3911975729@nixpkgs.nixlore.dev>
In-Reply-To: <484423@nixpkgs.nixlore.dev>
References: <484423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484423#pullrequestreview-3911975729
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes LGTM, but I'm not fluent enough with Rust to merge this. One Question: You wrote the `makeCacheWritable` argument is needed, but it is not used in the test, how come?

Reviewed-by: doronbehar <doronbehar@users.noreply.github.com>
