From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet: Fix Zsh completions and generate native completions for SDK 10+
Date: Tue, 01 Dec 2026 17:22:41 +0000
Message-ID: <596042.c7319201999@nixpkgs.nixlore.dev>
In-Reply-To: <596042@nixpkgs.nixlore.dev>
References: <596042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596042#issuecomment-7319201999
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems fine, but do you think it would be wise to move dotnet 10+ to use `dotnet completions script`?  I guess it's purely a performance thing?

Also, since this is a mass (dotnet) rebuild it might make sense to include it in the next monthly updates.
