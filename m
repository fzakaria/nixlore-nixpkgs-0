From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.13-numpy: cannot import on `x86-64` (non `x86-64-v2`)
Date: Sat, 28 Mar 2026 13:44:06 +0000
Message-ID: <504266.c4148098564@nixpkgs.nixlore.dev>
In-Reply-To: <504266@nixpkgs.nixlore.dev>
References: <504266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504266#issuecomment-4148098564
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a few issues related to using older CPUs with the 2.4.0 release. https://github.com/numpy/numpy/issues/30492

I'm not sure how to handle this most effectively in nixpkgs. But before this is fixed, it looks like you can build from source locally to fix this for >=2.4.0, or override the package to get an older version.
