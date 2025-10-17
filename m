From: "MDM23" <MDM23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surrealist: 3.2.4 -> 3.6.1
Date: Fri, 17 Oct 2025 07:14:41 +0000
Message-ID: <439262.c3414180775@nixpkgs.nixlore.dev>
In-Reply-To: <439262@nixpkgs.nixlore.dev>
References: <439262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439262#issuecomment-3414180775
X-GitHub-Login: MDM23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @MDM23 can you merge? Everything works, except darwin platform. So, I suggest merging that way and just wait until somebody provides the right hashes for node_modules

Makes sense. I suggest marking darwin [as broken](https://ryantm.github.io/nixpkgs/stdenv/meta/#var-meta-badPlatforms) for now, in that case:

```nix
meta = {
  # ...
  badPlatforms = lib.platforms.darwin;
};
```

I got no merge permissions, but when CI succeeds, I think somebody else can check this out!
