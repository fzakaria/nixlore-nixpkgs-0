From: "silicalet" <silicalet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atomgit-cli: 0.7.4 -> 0.7.5
Date: Tue, 08 Dec 2026 04:10:22 +0000
Message-ID: <598167.c7505586473@nixpkgs.nixlore.dev>
In-Reply-To: <598167@nixpkgs.nixlore.dev>
References: <598167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598167#issuecomment-7505586473
X-GitHub-Login: silicalet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that is a issue, maybe i should add `__darwinAllowLocalNetworking = finalAttrs.finalPackage.doCheck;` just like what `gh` did
