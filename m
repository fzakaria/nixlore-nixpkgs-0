From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: lvm2.man (run path)
Date: Tue, 19 Aug 2025 08:41:44 +0000
Message-ID: <434933.c3199807326@nixpkgs.nixlore.dev>
In-Reply-To: <434933@nixpkgs.nixlore.dev>
References: <434933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434933#issuecomment-3199807326
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it would be good to find the most 'upstream' solution for the issue as possible. I'm not too familiar with `binfmt` but I presume that `/run/binfmt` is useful for something. If not then we should definitely drop it. If it is useful, perhaps we should change the sandbox to always have a (potentially empty) `/run`. Not entirely sure if that'd need a change in nixpkgs or in nix itself?
