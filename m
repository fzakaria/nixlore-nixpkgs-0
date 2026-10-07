From: "Mop-u" <Mop-u@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: quartus-prime-lite
Date: Wed, 07 Oct 2026 12:03:33 +0000
Message-ID: <569588.c6037499284@nixpkgs.nixlore.dev>
In-Reply-To: <569588@nixpkgs.nixlore.dev>
References: <569588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569588#issuecomment-6037499284
X-GitHub-Login: Mop-u
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think i have it working - the base URL also has to change to `download.altera.com` instead of `downloads.intel.com` - I'll make a PR shortly

(curlOptsList method you used works also, I'll drop the whole header file thing)
