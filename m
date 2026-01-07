From: "MaxWipfli" <MaxWipfli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] treewide: prepare Rust packages for structuredAttrs by putting RUSTFLAGS in env
Date: Wed, 07 Jan 2026 16:27:30 +0000
Message-ID: <475545.r3635681932@nixpkgs.nixlore.dev>
In-Reply-To: <475545@nixpkgs.nixlore.dev>
References: <475545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475545#pullrequestreview-3635681932
X-GitHub-Login: MaxWipfli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me from manually reviewing the diff. I marked the two places where there are "semantic" changes. The rest is just rearranging of Nix expressions. I haven't tested anything.

The two changes of spaces to `=` seems reasonable, I just marked them for reviewer convenience.

Reviewed-by: MaxWipfli <MaxWipfli@users.noreply.github.com>
