From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] wolfssl: drop
Date: Mon, 30 Mar 2026 17:21:11 +0000
Message-ID: <504471.c4156761721@nixpkgs.nixlore.dev>
In-Reply-To: <504471@nixpkgs.nixlore.dev>
References: <504471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504471#issuecomment-4156761721
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, the more I think about this, the less I like the idea of this change. It's not a problem having wolfssl as an option. I think the perceived benefit to "security" auditing overhead is minimal-to-non-existant... Think about it, as you point out, hardly any packages are using wolfssl right now.

As far as licensing goes, are we really distributing as one piece? If I install a gpl3 package the pulls in wolfssl, then I install a gpl2-only package that uses wolfssl... well wolfssl is already in my store, so it's not going to get pulled again. What exactly are we distributing that violates either license? 

More importantly, for most of these packages, including the ones I am a maintainer on, this is not an issue anyway as they are not gpl2-only.
