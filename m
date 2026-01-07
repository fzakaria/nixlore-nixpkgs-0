From: "sharpchen" <sharpchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet10: `dnx` not included in PATH
Date: Wed, 07 Jan 2026 13:27:57 +0000
Message-ID: <477657.c3718890775@nixpkgs.nixlore.dev>
In-Reply-To: <477657@nixpkgs.nixlore.dev>
References: <477657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477657#issuecomment-3718890775
X-GitHub-Login: sharpchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure how we should handle this in our wrappers and properly support multiple combined SDKs, etc.

`dnx` is simply a wrapper script of `path/to/dotnet dnx` so it should be managed along with main `dotnet` executable.

> In the meantime can you use dotnet dnx and report any problems with it?

It works fine, if `dotnet tool` works, it should work too I guess.
