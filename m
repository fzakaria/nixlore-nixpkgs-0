From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yt-dlp: dependencies issue
Date: Fri, 12 Sep 2025 13:09:41 +0000
Message-ID: <442115.c3285236802@nixpkgs.nixlore.dev>
In-Reply-To: <442115@nixpkgs.nixlore.dev>
References: <442115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442115#issuecomment-3285236802
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream is overwhelmed by issues that are actually distribution issues. 

Nixpkgs is overwhelmed by issues that are support or upstream issues and not packaging issues. This isn't a support forum.

> In this case i tried installing `atomicparsley`, `python313Packages.mutagen` and `python312Packages.mutagen`, but I'm not sure everything is working correctly under the hood, so before opening an issue upstream I want to be sure everything is working correctly on my end, 

If you knew how nix packaging works you would realize that those dependencies are already pulled in. You can check this simply by reading the source file. If you don't know how to read a nix source file I would suggest learning how to before filing non-issues.

> especially since NixOS has many quirks.

Other distros are available. In fact you could have checked whether this was a packaging issue by e.g. installing on another distro (e.g. inside a docker image), and checking whether you got the same output. You do, proving it's not a packaging issue.
