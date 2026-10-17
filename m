From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Vendored OpenSSL libraries
Date: Sat, 17 Oct 2026 08:46:25 +0000
Message-ID: <570550.c6231912050@nixpkgs.nixlore.dev>
In-Reply-To: <570550@nixpkgs.nixlore.dev>
References: <570550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570550#issuecomment-6231912050
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-locate --regex 'libmbed(tls|crypto)\.(so|a)'`

```
[...]
julia_111-bin.out                                     0 s /nix/store/wx0qjxdqpnli5zabznxmm19dygr70qkm-julia-bin-1.11.9/lib/julia/libmbedcrypto.so
julia_111-bin.out                               656,900 x /nix/store/wx0qjxdqpnli5zabznxmm19dygr70qkm-julia-bin-1.11.9/lib/julia/libmbedcrypto.so.2.28.6
julia_111-bin.out                                     0 s /nix/store/wx0qjxdqpnli5zabznxmm19dygr70qkm-julia-bin-1.11.9/lib/julia/libmbedcrypto.so.7
julia_111-bin.out                                     0 s /nix/store/wx0qjxdqpnli5zabznxmm19dygr70qkm-julia-bin-1.11.9/lib/julia/libmbedtls.so
julia_111-bin.out                                     0 s /nix/store/wx0qjxdqpnli5zabznxmm19dygr70qkm-julia-bin-1.11.9/lib/julia/libmbedtls.so.14
julia_111-bin.out                               303,400 x /nix/store/wx0qjxdqpnli5zabznxmm19dygr70qkm-julia-bin-1.11.9/lib/julia/libmbedtls.so.2.28.6
julia_111.out                                         0 s /nix/store/gwyjbz1s6p9yl4ilwqk0zp032l9qh9qw-julia-1.11.9/lib/julia/libmbedcrypto.so
julia_111.out                                   569,176 x /nix/store/gwyjbz1s6p9yl4ilwqk0zp032l9qh9qw-julia-1.11.9/lib/julia/libmbedcrypto.so.2.28.6
julia_111.out                                         0 s /nix/store/gwyjbz1s6p9yl4ilwqk0zp032l9qh9qw-julia-1.11.9/lib/julia/libmbedcrypto.so.7
julia_111.out                                         0 s /nix/store/gwyjbz1s6p9yl4ilwqk0zp032l9qh9qw-julia-1.11.9/lib/julia/libmbedtls.so
julia_111.out                                         0 s /nix/store/gwyjbz1s6p9yl4ilwqk0zp032l9qh9qw-julia-1.11.9/lib/julia/libmbedtls.so.14
julia_111.out                                   223,432 x /nix/store/gwyjbz1s6p9yl4ilwqk0zp032l9qh9qw-julia-1.11.9/lib/julia/libmbedtls.so.2.28.6
julia-lts.out                                         0 s /nix/store/bmhdchd108p57hi2zpyykbivikhylcnz-julia-bin-1.10.12/lib/julia/libmbedcrypto.so
julia-lts.out                                   553,716 x /nix/store/bmhdchd108p57hi2zpyykbivikhylcnz-julia-bin-1.10.12/lib/julia/libmbedcrypto.so.2.28.10
julia-lts.out                                         0 s /nix/store/bmhdchd108p57hi2zpyykbivikhylcnz-julia-bin-1.10.12/lib/julia/libmbedcrypto.so.7
julia-lts.out                                         0 s /nix/store/bmhdchd108p57hi2zpyykbivikhylcnz-julia-bin-1.10.12/lib/julia/libmbedtls.so
julia-lts.out                                         0 s /nix/store/bmhdchd108p57hi2zpyykbivikhylcnz-julia-bin-1.10.12/lib/julia/libmbedtls.so.14
julia-lts.out                                   237,896 x /nix/store/bmhdchd108p57hi2zpyykbivikhylcnz-julia-bin-1.10.12/lib/julia/libmbedtls.so.2.28.10
```
on the topic of julia, it seems to *also* vendor `mbedtls`, and a significantly older version at that.
