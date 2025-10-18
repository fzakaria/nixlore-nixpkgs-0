From: "iniw" <iniw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-bin: support darwin platforms
Date: Sat, 18 Oct 2025 12:35:16 +0000
Message-ID: <449760.c3418401556@nixpkgs.nixlore.dev>
In-Reply-To: <449760@nixpkgs.nixlore.dev>
References: <449760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449760#issuecomment-3418401556
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same thing as [`floorp-bin`](https://github.com/NixOS/nixpkgs/pull/439994#discussion_r2330134092) then. The `dontFixup = true` approach that I got from [`firerox-bin`](https://github.com/NixOS/nixpkgs/pull/410404) clearly doesn't work for neither package. Seems like a more general nixpkgs problem and not `thunderbird-bin` specific, so I think it should just be merged regardless.
