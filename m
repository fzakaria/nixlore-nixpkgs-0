From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin regressions from autoconf update on staging-next
Date: Sun, 19 Apr 2026 18:54:05 +0000
Message-ID: <511329.c4276585666@nixpkgs.nixlore.dev>
In-Reply-To: <511329@nixpkgs.nixlore.dev>
References: <511329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511329#issuecomment-4276585666
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Ruby's `installCheckPhase` is still failing with your latest patch (and I don't see an obvious fix):
```
       > Running phase: installCheckPhase
       > CC='clang -std=gnu23' should be 'clang' by default
       For full logs, run:
         nix log /nix/store/d4irb2s2f99sn6scaghjabrqhmp331qa-ruby-3.4.9.drv
```

I'm testing this on `staging-next`
