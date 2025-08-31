From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceVars: work around content-addressed output path shenanigans
Date: Sun, 31 Aug 2025 21:06:21 +0000
Message-ID: <439003.c3240411693@nixpkgs.nixlore.dev>
In-Reply-To: <439003@nixpkgs.nixlore.dev>
References: <439003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439003#issuecomment-3240411693
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if the issue would be considered "common", but it certainly is an issue. However, I'd expect that most cases of patches being filtered are hidden in out-of-tree in nixpkgs overlays.

That said, if there is another possible workaround to this that I missed that would be considered less intrusive then I'm all ears, because on my testing configuration this patch causes ~2700 derivations to be reevaluated.
