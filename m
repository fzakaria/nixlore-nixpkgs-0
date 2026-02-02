From: "MoritzR" <MoritzR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkwarden: 2.13.4 -> 2.13.5
Date: Mon, 02 Feb 2026 12:44:40 +0000
Message-ID: <483764.c3834909303@nixpkgs.nixlore.dev>
In-Reply-To: <483764@nixpkgs.nixlore.dev>
References: <483764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483764#issuecomment-3834909303
X-GitHub-Login: MoritzR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @MiniHarinn, I used that to update the hash and it is pulling the new version now:
```bash
❯ cat /nix/store/16ymwzk05yw9jfabb3y9bqa61p41jf3l-linkwarden-2.13.5/share/linkwarden/apps/web/package.json | jq ".version"
"v2.13.5"
```
