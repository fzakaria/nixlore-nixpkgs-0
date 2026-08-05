From: "icyrockcom" <icyrockcom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse-archive: 1.22 -> 1.24
Date: Wed, 05 Aug 2026 16:46:50 +0000
Message-ID: <549061.c5194658617@nixpkgs.nixlore.dev>
In-Reply-To: <549061@nixpkgs.nixlore.dev>
References: <549061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549061#issuecomment-5194658617
X-GitHub-Login: icyrockcom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao looking at my path, it looks like `/run/current-system/sw/bin` would be the right thing to use in NixOS. Does that sound reasonable?

Though looks like there's `-o unsafe_path` to work around that in 1.24 and it seems to be only needed for archives not supported by `libarchive`, which seems to support plenty, so this may not be that big of an issue even without updating the safe path list and would avoid having a potentially finicky patch. What are your thoughts on that?
