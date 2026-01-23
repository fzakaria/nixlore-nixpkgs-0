From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ament-package: 0.18.2 -> 0.16.5
Date: Fri, 23 Jan 2026 08:10:14 +0000
Message-ID: <482471.c3788954600@nixpkgs.nixlore.dev>
In-Reply-To: <482471@nixpkgs.nixlore.dev>
References: <482471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482471#issuecomment-3788954600
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think, we shouldn't downgrade. According to https://github.com/ament/ament_package/tags It looks to be normal, that older versions get maintanance updates. Therefore I think a downgrade wouldn't improve the workability of this package and will cause dependency errors for other packages, which use this package.
