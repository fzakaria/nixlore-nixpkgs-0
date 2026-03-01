From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thunderbird: add languagePacks config
Date: Sun, 01 Mar 2026 00:03:40 +0000
Message-ID: <473129.c3978666214@nixpkgs.nixlore.dev>
In-Reply-To: <473129@nixpkgs.nixlore.dev>
References: <473129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473129#issuecomment-3978666214
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean, if you want a script, here is a simple one line proof of concept:

```bash
curl https://releases.mozilla.org/pub/thunderbird/releases/147.0.2/linux-x86_64/xpi/ | htmlq -t a | tail -n +2 | sed 's/\.xpi//g'
```
