From: "Underknowledge" <Underknowledge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-collector-builder: 0.134.0 -> 0.135.0
Date: Sun, 12 Oct 2025 19:22:43 +0000
Message-ID: <441965.c3395255036@nixpkgs.nixlore.dev>
In-Reply-To: <441965@nixpkgs.nixlore.dev>
References: <441965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441965#issuecomment-3395255036
X-GitHub-Login: Underknowledge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-ryantm 
This... is quite odd 

```bash
/nix/store/9cqfik3g1xqgcmjhdzb378ymwvzljf4h-otelcol-contrib-0.135.0/bin/otelcol-contrib --version  
# otelcol-contrib version 0.124.0
```
Last time the surce hash got updated 
https://github.com/r-ryantm/nixpkgs/commit/015fddc663712a1dd3c639409aad646aa6b42325 
Yea - I nont understand the builder at all - But how the *** it wont complain if the release is set to .135 but its using the same hash as .124?
