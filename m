From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.torch: fix inductor on darwin
Date: Mon, 29 Jun 2026 23:50:25 +0000
Message-ID: <535046.c4838588235@nixpkgs.nixlore.dev>
In-Reply-To: <535046@nixpkgs.nixlore.dev>
References: <535046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535046#issuecomment-4838588235
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* `nltk` has a failing test: `test_chartparser_app_uses_pickle_load_not_pickle_load_standard`
* `gradio` needs a relaxed dependency on `starlette`
* `torchmd-net` has additional failures for `test_dummy_train` (I would just disable the test)

These block a large number of packages on Darwin.
