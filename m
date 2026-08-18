From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: upstream allignment and add pkg to path
Date: Tue, 18 Aug 2026 21:06:04 +0000
Message-ID: <507414.c5334056703@nixpkgs.nixlore.dev>
In-Reply-To: <507414@nixpkgs.nixlore.dev>
References: <507414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507414#issuecomment-5334056703
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi @SuperSandro2000, I just tested this against the newest version. Everything works as expected. Also claiming works with the change

```
Aug 18 23:02:56 HOSTNAME netdata[1328621]: CLAIM: Found a valid claimed_id, setting state to AGENT_CLAIMED
```

This should still be merged, since it updates the deprecated way to to claim an instance.
