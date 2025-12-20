From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gscan2pdf
Date: Sat, 20 Dec 2025 18:23:44 +0000
Message-ID: <472749.c3678014486@nixpkgs.nixlore.dev>
In-Reply-To: <472749@nixpkgs.nixlore.dev>
References: <472749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472749#issuecomment-3678014486
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting Zax71 (2025-12-20 18:24 CET):
> The patch from
> https://github.com/NixOS/nixpkgs/issues/355168#issuecomment-3418603081
> doesn't seem to work

Seems like the new failure on Hydra uses imagemagick 7.1.2-9.
A good build there was using 7.1.2-8.
Could you try building with that exact version?
