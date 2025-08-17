From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qbittorrent-enhanced & qbittorrent: cannot launch
Date: Sun, 17 Aug 2025 08:13:14 +0000
Message-ID: <430307.c3194217734@nixpkgs.nixlore.dev>
In-Reply-To: <430307@nixpkgs.nixlore.dev>
References: <430307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430307#issuecomment-3194217734
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem started occurring with the merge of [f170812e](https://github.com/NixOS/nixpkgs/commit/f170812e) since in the prior commit, it worked. [@wegank](https://github.com/wegank)

The prior commit 21c8cd5db9b7384b5a4b0b836f25cabdfd73d82b doesn't work for me
```
qbittorrent                                                                                                                                1m 40s 06:05:45 PM
qt.qpa.plugin: Could not find the Qt platform plugin "cocoa" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

zsh: abort      qbittorrent

```

This commit worked for me https://github.com/NixOS/nixpkgs/commit/6027c30c8e9810896b92429f0092f624f7b1aace
