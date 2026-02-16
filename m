From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: fix build
Date: Mon, 16 Feb 2026 11:29:57 +0000
Message-ID: <490981.r3808092015@nixpkgs.nixlore.dev>
In-Reply-To: <490981@nixpkgs.nixlore.dev>
References: <490981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490981#pullrequestreview-3808092015
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff looks good, I'm currently rebuilding all packages just to be sure.

I don't understand it either: on the other PR evaluating `crystal` fails, but works on the previous commit, so why are the eval checks passing and why are there are no new rebuilds?

Could be another instance of https://github.com/NixOS/nixpkgs/issues/397184.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
