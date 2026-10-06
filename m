From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darktable: 5.6.0 -> 5.6.2
Date: Tue, 06 Oct 2026 00:35:23 +0000
Message-ID: <570649.c6006607782@nixpkgs.nixlore.dev>
In-Reply-To: <570649@nixpkgs.nixlore.dev>
References: <570649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570649#issuecomment-6006607782
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, here we go, the culprit has surfaced!
```
path lookup '/var/empty/.config/darktable' fails with: 'No such file or directory'
```
I guess `writableTmpDirAsHomeHook` should fix that. Will look into this tomorrow.
