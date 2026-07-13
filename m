From: "amusingimpala75" <amusingimpala75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtommath: expose mp_set_double on darwin
Date: Mon, 13 Jul 2026 00:20:35 +0000
Message-ID: <533430.c4953381657@nixpkgs.nixlore.dev>
In-Reply-To: <533430@nixpkgs.nixlore.dev>
References: <533430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533430#issuecomment-4953381657
X-GitHub-Login: amusingimpala75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 To reiterate, I don't think making this patch apply unconditionally would be correct, and it doesn't appear to be necessary on Linux systems as `glibc` sets the macro on supported systems. But if you want the change to be unconditional before approving this I can, I just wanted to voice my concerns.
