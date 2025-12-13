From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: december 2025 updates
Date: Sat, 13 Dec 2025 14:09:21 +0000
Message-ID: <469483.c3649467851@nixpkgs.nixlore.dev>
In-Reply-To: <469483@nixpkgs.nixlore.dev>
References: <469483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469483#issuecomment-3649467851
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, I'm not sure I understand what is going on, this is my first package. Is there something other than `dotnet-sdk = dotnetCorePackages.sdk_10_0;` I should be using in the package?

It's nothing you did wrong exactly, it's just that it requires Microsoft.AspNetCore.App.Internal.Assets (because it uses razor?), and that's not something we currently package.

If we have to, we can just update it to 10.0.1 with fetch-deps, but I'll try to find a better way and get back to you.
