From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet: October 2026 SDK channel updates (8.0, 9.0, 10.0, 11.0)
Date: Mon, 26 Oct 2026 12:22:11 +0000
Message-ID: <574338.c6415883905@nixpkgs.nixlore.dev>
In-Reply-To: <574338@nixpkgs.nixlore.dev>
References: <574338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574338#issuecomment-6415883905
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Microsoft released some security fixes this weekend:

https://devblogs.microsoft.com/dotnet/dotnet-october-2026-oob-security-updates/

We should grab those too, since we haven't even been able to do a nixpkgs-review on the previous versions yet.

Unfortunately I wasn't able to run the update scripts due to bad signatures: https://github.com/dotnet/dotnet/issues/10452.
