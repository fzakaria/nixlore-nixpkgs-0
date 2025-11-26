From: "DaGenix" <DaGenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gitui (aarch64-darwin)
Date: Wed, 26 Nov 2025 05:56:42 +0000
Message-ID: <450861.c3579340200@nixpkgs.nixlore.dev>
In-Reply-To: <450861@nixpkgs.nixlore.dev>
References: <450861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450861#issuecomment-3579340200
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is an LLVM issue. I'm trying to bisect it. It builds with 20.1.8 but fails with 21.1.2.
