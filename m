From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clr-loader: 0.2.7 -> 0.2.10 + it and pythonnet to use .NET SDK 10
Date: Mon, 16 Feb 2026 06:19:31 +0000
Message-ID: <486605.c3906660689@nixpkgs.nixlore.dev>
In-Reply-To: <486605@nixpkgs.nixlore.dev>
References: <486605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486605#issuecomment-3906660689
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lostmsu Apologies, I missed this before creating #490215. I'll close mine.

It looks like you're a maintainer on the `clr-loader` repository. Are you able to do the .NET 10 upgrade there, and cut a new release? It would be cleaner than carrying a patch.

@corngood The changes are mostly the same. I dropped the `netfx_loader` .NET Framework project build and ignored the `test_coreclr_properties` test. That's about it.
