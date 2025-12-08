From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fex on non-4K pagesize systems
Date: Mon, 08 Dec 2025 16:07:28 +0000
Message-ID: <468676.c3627747333@nixpkgs.nixlore.dev>
In-Reply-To: <468676@nixpkgs.nixlore.dev>
References: <468676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468676#issuecomment-3627747333
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not 100% sure if I like the approach because it introduces intentional impurity again, but I also can't think of a good solution (other than running the tests in muvm, maybe?).
Closing for now since the build failure is fixed. Thank you!
