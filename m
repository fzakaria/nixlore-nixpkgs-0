From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rio: build binary only
Date: Fri, 11 Sep 2026 13:51:29 +0000
Message-ID: <562109.c5635417066@nixpkgs.nixlore.dev>
In-Reply-To: <562109@nixpkgs.nixlore.dev>
References: <562109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562109#issuecomment-5635417066
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to work fine, whole /lib is gone now.

```
❯ du *
╭#┬───────────────────────────────path───────────────────────────────┬apparent┬physical╮
│0│/nix/store/2b1kv1vs8sgcks7r66cnmqj55lyx397h-rio-0.5.27/bin        │ 22.0 MB│ 22.0 MB│
│1│/nix/store/2b1kv1vs8sgcks7r66cnmqj55lyx397h-rio-0.5.27/nix-support│   120 B│  4.0 kB│
│2│/nix/store/2b1kv1vs8sgcks7r66cnmqj55lyx397h-rio-0.5.27/share      │930.1 kB│942.0 kB│
╰─┴──────────────────────────────────────────────────────────────────┴────────┴────────╯
```

nixpkgs-review is in progress.
