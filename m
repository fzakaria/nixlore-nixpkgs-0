From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: segfaulting
Date: Mon, 13 Oct 2025 16:30:54 +0000
Message-ID: <448456.c3398218192@nixpkgs.nixlore.dev>
In-Reply-To: <448456@nixpkgs.nixlore.dev>
References: <448456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448456#issuecomment-3398218192
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would be somewhat surprised if it was an HIP thing, since afaik Resolve only uses OpenCL. But I’m not too familiar with AMD GPU ecosystem.

I probably won’t have much time to look into this deeply for a while, though my experience with Resolve and similar issues is that `strace -f` is typically quite enlightening once one wades through all the output.
