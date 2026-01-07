From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet10: `dnx` not included in PATH
Date: Wed, 07 Jan 2026 12:30:11 +0000
Message-ID: <477657.c3718647321@nixpkgs.nixlore.dev>
In-Reply-To: <477657@nixpkgs.nixlore.dev>
References: <477657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477657#issuecomment-3718647321
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how we should handle this in our wrappers and properly support multiple combined SDKs, etc.

In the meantime can you use `dotnet dnx` and report any problems with it?
