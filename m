From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librice: init at 0.3.0
Date: Sun, 29 Mar 2026 00:35:34 +0000
Message-ID: <504508.c4149114304@nixpkgs.nixlore.dev>
In-Reply-To: <504508@nixpkgs.nixlore.dev>
References: <504508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504508#issuecomment-4149114304
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ tree /nix/store/2w8n9q7xpy8bnm1x86dczazzsy7lnn1c-librice-0.4.0
/nix/store/2w8n9q7xpy8bnm1x86dczazzsy7lnn1c-librice-0.4.0

0 directories, 0 files
```

It builds but looks like nothing are installed :joy:

Looking at [gnome-build-meta](https://gitlab.gnome.org/GNOME/gnome-build-meta/-/merge_requests/4146/diffs) I guess we will probably need to do two `cargo cinstall`. Checking whether `webkitgtk_6_0` (with enableExperimental = true) passes the configure phase will be a good idea to smoke test this.
