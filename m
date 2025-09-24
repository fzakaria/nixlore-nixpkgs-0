From: "poly2it" <poly2it@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.xformers with cudaSupport
Date: Wed, 24 Sep 2025 08:37:58 +0000
Message-ID: <445513.c3327228159@nixpkgs.nixlore.dev>
In-Reply-To: <445513@nixpkgs.nixlore.dev>
References: <445513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445513#issuecomment-3327228159
X-GitHub-Login: poly2it
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that reverting fixes the issue, however, I also had to remove `openmp` from the package inputs.
