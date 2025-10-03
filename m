From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: make gc mark trace buffer configurable, disable by default
Date: Fri, 03 Oct 2025 11:14:41 +0000
Message-ID: <448201.c3365300723@nixpkgs.nixlore.dev>
In-Reply-To: <448201@nixpkgs.nixlore.dev>
References: <448201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448201#issuecomment-3365300723
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And good catch, BTW.

I would posit that having the most performant setting by default is A Good Thing™, since most people, most of the time, are going to enjoy having a 5% more performant GC.

I would also posit that, in order to cover the case where GC debugging is needed, this knob should be documented, possibly in the NEWS file, but also maybe in a comment on the code?

At any rate, thanks for bringing it up!
