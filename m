From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph.tests: Add Bluestore multi-node + CephFS tests, mark filestore deprecated
Date: Sun, 14 Jun 2026 21:53:45 +0000
Message-ID: <531023.c4703194032@nixpkgs.nixlore.dev>
In-Reply-To: <531023@nixpkgs.nixlore.dev>
References: <531023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531023#issuecomment-4703194032
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this is only changing tests beyond the

```nix
        "/var/log/ceph".d = defaultConfig;
```

I'm planning to merge this reasonably soon.
