From: "Tyler-Hardin" <Tyler-Hardin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goose-cli: 1.6.0 -> 1.11.0
Date: Wed, 15 Oct 2025 12:06:44 +0000
Message-ID: <451624.c3406076642@nixpkgs.nixlore.dev>
In-Reply-To: <451624@nixpkgs.nixlore.dev>
References: <451624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451624#issuecomment-3406076642
X-GitHub-Login: Tyler-Hardin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, missed your last comment. Here's what I use to test a package build inside the nixpkgs repo:
```
nix build .#packages.x86_64-linux.goose-cli
```

Thanks for your work on this. Looks good!
