From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onnxscript: disable flaky cuda tests
Date: Thu, 29 Jan 2026 23:46:26 +0000
Message-ID: <484764.c3820979705@nixpkgs.nixlore.dev>
In-Reply-To: <484764@nixpkgs.nixlore.dev>
References: <484764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484764#issuecomment-3820979705
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - nondeterminism is not really a reason for disabling tests, esp. for parallel programs where it's inherent;

If your test cannot handle nondeterminism, your test is broken.
