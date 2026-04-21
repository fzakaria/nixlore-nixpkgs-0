From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zellijPlugins: init
Date: Tue, 21 Apr 2026 10:33:01 +0000
Message-ID: <511825.c4287832988@nixpkgs.nixlore.dev>
In-Reply-To: <511825@nixpkgs.nixlore.dev>
References: <511825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511825#issuecomment-4287832988
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the tmux plugin moval... there are 19 different tmux plugin maintainers

```
$ rg maintainers pkgs/misc/tmux-plugins/ | sed 's,.*\[,,; s,\].*,,; s,lib\.maintainers\.,,' | grep -vE "^( *)$" | sort -u | wc -l
```

That I don't want to mass-ping here, so lets only go with CC tmux maintainers @ethancedwards8 and @fpletz
