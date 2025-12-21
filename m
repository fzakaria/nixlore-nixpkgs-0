From: "hikdul" <hikdul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet: net10 SDK's `dotnet` raises "NETSDK1226: Prune Package data not found" build failure
Date: Sun, 21 Dec 2025 12:22:26 +0000
Message-ID: <462010.c3678748750@nixpkgs.nixlore.dev>
In-Reply-To: <462010@nixpkgs.nixlore.dev>
References: <462010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462010#issuecomment-3678748750
X-GitHub-Login: hikdul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All rigth for now the temporally solution is use
```
  <PropertyGroup>
 	 <AllowMissingPrunePackageData>true</AllowMissingPrunePackageData>
  </PropertyGroup>
```
thanks...
