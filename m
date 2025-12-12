From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: 1.7.34 -> 1.8.26
Date: Fri, 12 Dec 2025 09:43:53 +0000
Message-ID: <460030.r3571095860@nixpkgs.nixlore.dev>
In-Reply-To: <460030@nixpkgs.nixlore.dev>
References: <460030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460030#pullrequestreview-3571095860
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> This issue occurs because the papermill package is not included in the Python environment. Adding papermill via extraPythonPackages to the Quarto environment should fix the error. I don't know whether papermill should be included by default or if we should keep Quarto minimal and let users extend it as needed.

I think it can go into `optional-dependencies` in a future PR.

Diff looks good.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
