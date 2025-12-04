From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.8.0 -> 2.8.4
Date: Thu, 04 Dec 2025 07:31:08 +0000
Message-ID: <463836.r3538532139@nixpkgs.nixlore.dev>
In-Reply-To: <463836@nixpkgs.nixlore.dev>
References: <463836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463836#pullrequestreview-3538532139
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with 
```
netdataCloud.override {
    withNdsudo = true;
    withIpmi = false;
};
```

Also this update fixes https://github.com/netdata/netdata/issues/21343 for me.

Reviewed-by: pedorich-n <pedorich-n@users.noreply.github.com>
