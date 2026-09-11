From: "donottellmetonottellyou" <donottellmetonottellyou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prismlauncher: security/reproducibility problem with native libraries/java installation
Date: Fri, 11 Sep 2026 19:16:28 +0000
Message-ID: <562371.c5639484798@nixpkgs.nixlore.dev>
In-Reply-To: <562371@nixpkgs.nixlore.dev>
References: <562371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562371#issuecomment-5639484798
X-GitHub-Login: donottellmetonottellyou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, this applies to both the global installation (prism-wide) of java/native libraries and per instance overrides. This has caused me hours of debugging only to realize that I forgot to update my java path when I updated the system.

If it doesn't make sense to link to current-system, a simple solution could be to add dummy binaries to the outputs that point to the store versions, and would get updated on a new evaluation.
