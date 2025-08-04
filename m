From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dotnetCorePackages.sdk_10_0
Date: Mon, 04 Aug 2025 21:34:13 +0000
Message-ID: <430989.c3152470209@nixpkgs.nixlore.dev>
In-Reply-To: <430989@nixpkgs.nixlore.dev>
References: <430989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430989#issuecomment-3152470209
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I had assumed the `cd: null directory` was just a warning, but it's a new fatal error in bash 5.3.  Another example of this is #429699.

I'm going to investigate the underlying null `NUGET_PACKAGES`, since that's unexpected.
