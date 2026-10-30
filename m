From: "grische" <grische@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aic8800: init at 4.0+git20250410.b99ca8b6-2
Date: Fri, 30 Oct 2026 18:36:29 +0000
Message-ID: <443520.c6530658634@nixpkgs.nixlore.dev>
In-Reply-To: <443520@nixpkgs.nixlore.dev>
References: <443520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443520#issuecomment-6530658634
X-GitHub-Login: grische
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build failed using kernel 7.1.6

It needs the patches from the radxa repo:
- https://github.com/radxa-pkg/aic8800/blob/main/debian/patches/fix-linux-6.19-build.patch
- https://github.com/radxa-pkg/aic8800/blob/main/debian/patches/fix-linux-7.1-build.patch
- https://github.com/radxa-pkg/aic8800/blob/main/debian/patches/fix-linux-7.2-build.patch
- https://github.com/radxa-pkg/aic8800/blob/main/debian/patches/fix-linux-7.3-build.patch


See full series https://github.com/radxa-pkg/aic8800/blob/main/debian/patches/series
