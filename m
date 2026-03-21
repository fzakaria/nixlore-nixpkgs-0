From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{streamlit,apache-beam}: relax protobuf
Date: Sat, 21 Mar 2026 04:32:40 +0000
Message-ID: <501672.c4102240003@nixpkgs.nixlore.dev>
In-Reply-To: <501672@nixpkgs.nixlore.dev>
References: <501672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501672#issuecomment-4102240003
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AssertionError: Torch not compiled with CUDA enabled

Should we set
```
meta.broken = torch.cudaCapabilities != [ ];
```
for unsloth-zoo?
