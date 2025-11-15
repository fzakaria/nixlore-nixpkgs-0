From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet: net10 SDK's `dotnet` raises "NETSDK1226: Prune Package data not found" build failure
Date: Sat, 15 Nov 2025 19:22:48 +0000
Message-ID: <462010.c3536800372@nixpkgs.nixlore.dev>
In-Reply-To: <462010@nixpkgs.nixlore.dev>
References: <462010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462010#issuecomment-3536800372
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `<AllowMissingPrunePackageData>true</AllowMissingPrunePackageData>` in the net10 fsproj does cause the build to succeed.
