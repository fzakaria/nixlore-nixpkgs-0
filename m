From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meshmc: init at 7.0.1
Date: Mon, 13 Apr 2026 17:00:03 +0000
Message-ID: <509620.r4100413768@nixpkgs.nixlore.dev>
In-Reply-To: <509620@nixpkgs.nixlore.dev>
References: <509620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509620#pullrequestreview-4100413768
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your first contribution!

PR body preamble looks AI-generated... please either mark it as such or write it yourself...

diff generally looks good, though there's been some heavy copying from prismlauncher's derivation. Seems fine since they're both forks of the same thing.

You should probably split the PR up into 2 commits:
```
maintainers: add yongdohyun
meshmc: init at 7.0.1
```

Now this MMC fork looks a little young, are you sure it fits the [package guidelines](https://github.com/nixos/nixpkgs/blob/master/pkgs/README.md)? You might be better of sticking to your flake as your project stabilizes.
