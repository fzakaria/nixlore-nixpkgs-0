From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .NET 8/9 are EOL
Date: Wed, 02 Dec 2026 02:00:09 +0000
Message-ID: <593430.c7332352442@nixpkgs.nixlore.dev>
In-Reply-To: <593430@nixpkgs.nixlore.dev>
References: <593430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/593430#issuecomment-7332352442
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cktiel That was included because `dotnet-ef` uses `buildDotnetGlobalTool`, but doesn't explicitly set `dotnet-runtime` so it falls back to the default of .NET 8.
