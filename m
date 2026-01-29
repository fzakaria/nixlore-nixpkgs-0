From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocaml: Enable tests for the ocaml compilers
Date: Thu, 29 Jan 2026 14:41:53 +0000
Message-ID: <479795.c3818112566@nixpkgs.nixlore.dev>
In-Reply-To: <479795@nixpkgs.nixlore.dev>
References: <479795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479795#issuecomment-3818112566
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's generally a good idea to run the test suite, and ensure there's no regressions. Shouldn't common things be cached by hydra once this hits master, so it becomes a non-issue for consumers?
