From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] dbeaver-bin: 26.0.5 -> 26.1.3
Date: Sun, 26 Jul 2026 07:35:29 +0000
Message-ID: <545847.c5082561861@nixpkgs.nixlore.dev>
In-Reply-To: <545847@nixpkgs.nixlore.dev>
References: <545847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545847#issuecomment-5082561861
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yzx9 I always use automatic backports. The problem was due to other changes that were forgotten to be backported I had to do it manually due to problems with automated backporting. 

Please LGTM. This is a very simple change and I already spent much more time on this backport than normal. Then we can close https://github.com/NixOS/nixpkgs/pull/545868 as not relevant anymore.
