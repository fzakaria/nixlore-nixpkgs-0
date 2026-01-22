From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/weechat: Drop user home directory configuration"
Date: Thu, 22 Jan 2026 23:38:57 +0000
Message-ID: <451570.r3695095486@nixpkgs.nixlore.dev>
In-Reply-To: <451570@nixpkgs.nixlore.dev>
References: <451570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451570#pullrequestreview-3695095486
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks!

I briefly tested it: starting the service on master fails with `/nix/store/s1ykxm2rssmc0cavmr5gc42s44xxilgr-unit-script-weechat-start/bin/weechat-start: line 4: /run/wrappers/bin/screen: No such file or directory`, works on this PR.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
