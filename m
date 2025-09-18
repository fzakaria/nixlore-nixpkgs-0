From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kvazaar: enable doCheck
Date: Thu, 18 Sep 2025 16:58:12 +0000
Message-ID: <443186.c3308563121@nixpkgs.nixlore.dev>
In-Reply-To: <443186@nixpkgs.nixlore.dev>
References: <443186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443186#issuecomment-3308563121
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke aarch64-linux, because `hm` does not build on that target whatsoever.
