From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cacert: 3.117 -> 3.119.1
Date: Sun, 04 Jan 2026 20:42:28 +0000
Message-ID: <476646.c3708409472@nixpkgs.nixlore.dev>
In-Reply-To: <476646@nixpkgs.nixlore.dev>
References: <476646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476646#issuecomment-3708409472
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nss$ jj log -r 'NSS_3_117_RTM..NSS_3_119_1_RTM' lib/ckfw/builtins/certdata.txt
◆  wpwqrsrm anna.weine@mozilla.com 2025-10-23 17:55:33 77a08203
│  Bug 1994866 - Remove four Commscope root certificates from NSS. r=bwilson,nss-reviewers,jschanck
~  (elided revisions)
◆  xqssxxtk djackson@mozilla.com 2025-10-02 15:52:28 c14fe8ae
│  Bug 1988913 - Add OISTE roots. r=nss-reviewers,nkulatova
~
```
