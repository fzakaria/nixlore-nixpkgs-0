From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [25.11] fluxcd: 2.7.5 -> 2.8.6
Date: Sun, 03 May 2026 12:04:01 +0000
Message-ID: <515651.c4366124046@nixpkgs.nixlore.dev>
In-Reply-To: <515651@nixpkgs.nixlore.dev>
References: <515651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515651#issuecomment-4366124046
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally, when backporting you want to be as close to master's history as possible. There are actually numerous commits that are missing in stable.

I collected them here:

```bash
$ git cherry-pick -x f71788bb170e539db166f10f4fdefa6264fead64 255249f73d6aef0a3eef8cf18cd19179e36ebf93 b0b4a0cf56a53cafa2d6757c99bb338271569624 3379c4f6d58b2508d826375ac6712077bf595652 a739dbbbc37769aceeb82441d6e694fa3e3cbc83 2a991964ba6ff4eec4f2ba08f8ef04816f260cd3 51d42037c744b05447716c38cce0b2eb773571c4 16dd9ac8f4265081de8c84642ce6beb5f5b6f6b3 3dfbbb094a2bcac1036a9a27dba5e75f7cb91b79 054bcd40ada56e3b53e0b6e378774e6ca00e6334

# skipping 1ea6ee81789ef527f9f9d63b8d43c7086d637758 as it's a treewide change
```

Edit: additionally, you can also add the flux-operator-mcp backport here
