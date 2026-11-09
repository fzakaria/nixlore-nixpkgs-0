From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.12.1 -> 2.12.2
Date: Mon, 09 Nov 2026 00:48:22 +0000
Message-ID: <578946.c6729595137@nixpkgs.nixlore.dev>
In-Reply-To: <578946@nixpkgs.nixlore.dev>
References: <578946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578946#issuecomment-6729595137
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm back from my vacation (Brazil). So i tried to fetch the archive from home (Europe) and I'm getting the same like you @snue. So for some reason depending on your geography you get a different file. I also don't see the the snapshot on the archive page. 

I triggered a new snapshot. Can you fetch it and check what hash you get.

```nix
fetchzip {
  url = "https://web.archive.org/web/20261109003701if_/https://app.netdata.cloud/agent.tar.gz";
  hash = "sha256-hA2ynyctynIJXyZFlcTtbm2sIVnMc87x+UMomMX0MvE=";
};
```

Since you helped last time @pedorich-n could you also try to fetch this.

---

#508784 first time this showed up
