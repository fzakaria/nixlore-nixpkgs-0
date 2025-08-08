From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama: build failure (regression) on aarch64-darwin
Date: Fri, 08 Aug 2025 13:21:30 +0000
Message-ID: <431464.c3167891678@nixpkgs.nixlore.dev>
In-Reply-To: <431464@nixpkgs.nixlore.dev>
References: <431464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431464#issuecomment-3167891678
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about applying [the patch offered to upstream](https://github.com/ollama/ollama/issues/11795#issuecomment-3165903544) to fix builds on darwin?

I feel that it's better to mark it as broken for now and it sounds like they are fixing it upstream. So I will leave it to the ollama team to fix this then doing a patch then later removing the patch because it's not used anymore is just a waste of time personally.
