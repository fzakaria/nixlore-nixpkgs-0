From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gvisor: build with Bazel and install the sidecar binaries, 20261116.0 -> 20261130.0
Date: Tue, 08 Dec 2026 16:14:54 +0000
Message-ID: <597243.c7523120912@nixpkgs.nixlore.dev>
In-Reply-To: <597243@nixpkgs.nixlore.dev>
References: <597243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597243#issuecomment-7523120912
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's a lot simpler, for sure! 😅
> 
> My thought process was more "well, we may as well align with upstream fully".

Yeah, it's entirely understandable, our documentation do not recommend using Bazel in-tree because it can make maintenance longer term a bit harder, unless gVisor is unreasonable to package without Bazel, I'd delay that, IME. (as someone who is maintaining an out-of-tree advanced packaging of Gerrit using Bazel… !)

How do you want to proceed? I'm happy to leave your authorship and review your PR.
