From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 25 Mar 2026 15:35:46 +0000
Message-ID: <446307.c4127589267@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4127589267
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gaelj are you able to use `cscli hubtest list` with your current module? Even if I do `cscli hubtest list --hub /var/lib/crowdsec/data/hub` I'm getting
```
Error: cscli hubtest list: unable to load hubtest: can't find crowdsec binary: exec: "crowdsec": executable file not found in $PATH
```
do you get this as well?
