From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dotnetCorePackages.sdk_10_0
Date: Mon, 04 Aug 2025 19:24:17 +0000
Message-ID: <430989.c3152065719@nixpkgs.nixlore.dev>
In-Reply-To: <430989@nixpkgs.nixlore.dev>
References: <430989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430989#issuecomment-3152065719
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is interesting.  I'm able to reproduce it locally, and I think it's deterministic.  `patch-nupkgs ''''` implies that `NUGET_PACKAGES` is missing/empty, but it's listed in the environment variables logged earlier.  I'll try to bisect it first.
