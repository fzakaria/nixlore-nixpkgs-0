From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vivaldi: 26.05 8.1.4087.48 undefined symbol: av_dynamic_hdr_smpte2094_app5_to_t35
Date: Tue, 21 Jul 2026 11:18:21 +0000
Message-ID: <542284.c5033294298@nixpkgs.nixlore.dev>
In-Reply-To: <542284@nixpkgs.nixlore.dev>
References: <542284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542284#issuecomment-5033294298
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think #543995 will solve my original problem. I'm totally confused now about what other problems I may have turned up while I was flailing around, in particular that `error while loading shared libraries: libffmpeg.so: cannot open shared object file: No such file or directory` was really odd - but it seems to have gone away. #542467 may still be a useful thing to have though to prevent future odd problems?
