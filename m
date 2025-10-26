From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit, fetchFromGitHub: preserve attributes through overrideAttrs
Date: Sun, 26 Oct 2025 22:43:50 +0000
Message-ID: <455637.c3448981417@nixpkgs.nixlore.dev>
In-Reply-To: <455637@nixpkgs.nixlore.dev>
References: <455637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455637#issuecomment-3448981417
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy The `passthru` issue needs to solve first before `fetchFromGitHub` could be reconstructed with `lib.extendMkDerivation`.

BTW, there are at least three competing implementation addressing this issue. The other two are:
- #294329
- #370432
