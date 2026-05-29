From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stirling-pdf: Proprietary features and login seem to be enabled
Date: Fri, 29 May 2026 21:43:13 +0000
Message-ID: <515792.c4580098753@nixpkgs.nixlore.dev>
In-Reply-To: <515792@nixpkgs.nixlore.dev>
References: <515792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515792#issuecomment-4580098753
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now I think I will re-enable the additional features by default and make a toggle to turn it off in the package. I don't want people to unexpectedly lose their auth stuff.

About the license, I will try to think of something.
Maybe just adding licenses.unfree when compiling with additional features?

I will not include the license changes in the PR that re-enables the additional features yet.
