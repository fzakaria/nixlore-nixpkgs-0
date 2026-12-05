From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] dart / flutter: enable strictDeps, enable structuredAttrs, modernize packages
Date: Sat, 05 Dec 2026 23:54:54 +0000
Message-ID: <562933.c7447935336@nixpkgs.nixlore.dev>
In-Reply-To: <562933@nixpkgs.nixlore.dev>
References: <562933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562933#issuecomment-7447935336
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note: This broke `flutterBuildFlags`, as it's now an array but buildPhase still expands it as `$flutterBuildFlags`, which drops all but the first.
> 
> Maybe something like this could work?

Thanks for the report. I don't think we need to jump through the `...FlagsArray` hoops though. Currently testing https://github.com/NixOS/nixpkgs/pull/598128 and it looks good so far.
