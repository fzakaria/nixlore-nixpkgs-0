From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: 4.6.3 -> 4.6.4
Date: Wed, 10 Dec 2025 15:14:09 +0000
Message-ID: <469322.c3637573722@nixpkgs.nixlore.dev>
In-Reply-To: <469322@nixpkgs.nixlore.dev>
References: <469322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469322#issuecomment-3637573722
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to have all other machines of these architectures available as remote builders, and then you run:

```
nixpkgs-review pr --systems 'aarch64-linux x86_64-linux aarch64-darwin x86_64-darwin' --post-result 469322
```

As for 'where did I get so many computers?', See:

https://nix-community.org/community-builders/
