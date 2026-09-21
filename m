From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.linol: fix compatibility with yojson 3.0.0
Date: Mon, 21 Sep 2026 11:54:29 +0000
Message-ID: <535238.c5760066447@nixpkgs.nixlore.dev>
In-Reply-To: <535238@nixpkgs.nixlore.dev>
References: <535238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535238#issuecomment-5760066447
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you provide a few explanations?

basically just replacing the vendored patch with fetchpatch2 and keep ppx_yojson_conv_lib on yojson 2 below 1.17.0 (see above reply)
