From: "LazyStability" <LazyStability@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Passage: Add plugin passthru
Date: Sat, 19 Sep 2026 17:19:56 +0000
Message-ID: <524417.c5743855763@nixpkgs.nixlore.dev>
In-Reply-To: <524417@nixpkgs.nixlore.dev>
References: <524417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524417#issuecomment-5743855763
X-GitHub-Login: LazyStability
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Yeah, I'd recommend to mark everything you didn't explicitly test as broken and then merge this.

Done. Everything but the pass-otp extension this pr touches is marked as broken when using passage. I will start porting some of the other extensions in the future. Do you prefer to have those bundled as one big pr or several smaller ones? Some will likely require working around upstreams disappearance. 

Somewhat related I just saw that the [pass-otp extension is now housed under a new github organization](https://github.com/pass-extension/pass-otp). Does that that interfere with this pr?
