From: "adeci" <adeci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] fetchFromGitHub: pass `owner`, `repo`, `rev`, `tag` to `mkDerivation` and make `rev` and `tag` overridable with `<pkg>.overrideAttrs`
Date: Thu, 30 Oct 2025 00:28:47 +0000
Message-ID: <456751.c3465528433@nixpkgs.nixlore.dev>
In-Reply-To: <456751@nixpkgs.nixlore.dev>
References: <456751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456751#issuecomment-3465528433
X-GitHub-Login: adeci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This `derivationArgs` approach is much cleaner. Attributes are directly accessible as `finalAttrs.owner` and override naturally now. Much better than nesting in `passthru`, which felt really hacky.
Tested successfully with my test case from #455637, and I'll be closing that with this succeeding it.
