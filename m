From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cuda_compat
Date: Fri, 20 Mar 2026 22:55:16 +0000
Message-ID: <491419.c4101352960@nixpkgs.nixlore.dev>
In-Reply-To: <491419@nixpkgs.nixlore.dev>
References: <491419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491419#issuecomment-4101352960
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

H'm, I must say though: I really hadn't thought of "we might include `cuda_compat` accidentally" when we were conditioning this on `meta.unsupported` (not that this justifies what devenv did).

Setting `allowUnsupportedSystem` shouldn't and doesn't (?) change the value of `unsupported`.
