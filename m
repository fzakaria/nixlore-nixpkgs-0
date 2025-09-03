From: "MelihDarcanxyz" <MelihDarcanxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.12-rapidocr-onnxruntime
Date: Wed, 03 Sep 2025 16:49:21 +0000
Message-ID: <439898.c3250009125@nixpkgs.nixlore.dev>
In-Reply-To: <439898@nixpkgs.nixlore.dev>
References: <439898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439898#issuecomment-3250009125
X-GitHub-Login: MelihDarcanxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only have this in my NixOS config:

```nix
nixpkgs.config.cudaSupport = true;
```

And `cudatoolkit` is installed too.

No other overlays or overrides to my knowledge.
