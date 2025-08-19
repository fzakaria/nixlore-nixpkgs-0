From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: lvm2.man (run path)
Date: Tue, 19 Aug 2025 08:33:53 +0000
Message-ID: <434933.c3199780774@nixpkgs.nixlore.dev>
In-Reply-To: <434933@nixpkgs.nixlore.dev>
References: <434933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434933#issuecomment-3199780774
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the proper fix here is to actually fix the `binfmt` setup creating a sandbox difference, not random patching of the packages you happen to stumble upon?
