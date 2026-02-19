From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.vllm: 0.14.0 -> 0.15.1
Date: Thu, 19 Feb 2026 11:10:11 +0000
Message-ID: <483505.c3926546902@nixpkgs.nixlore.dev>
In-Reply-To: <483505@nixpkgs.nixlore.dev>
References: <483505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483505#issuecomment-3926546902
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes CVE-2026-22778 / https://github.com/NixOS/nixpkgs/issues/488751

Can one of the maintainers take a look at backporting the security fixes to stable branch which is currently using vLLM 0.11.2?
