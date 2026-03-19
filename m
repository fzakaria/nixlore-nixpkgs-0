From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webdump: init at 0.2
Date: Thu, 19 Mar 2026 15:19:29 +0000
Message-ID: <501026.r3975904164@nixpkgs.nixlore.dev>
In-Reply-To: <501026@nixpkgs.nixlore.dev>
References: <501026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501026#pullrequestreview-3975904164
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Fix the hash mismatch is source (due to rev change) and moved to use `PREFIX` rather than `DESTDIR` (because it was installing in the wrong location).

Tested with 
```
url=https://github.com/NixOS/nixpkgs/pull/501026 sh -c 'curl -s "$url" | ./result/bin/webdump -r -b "$url"'
```

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
