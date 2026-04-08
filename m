From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-{web,desktop}: 1.12.10 -> 1.12.14
Date: Wed, 08 Apr 2026 10:55:43 +0000
Message-ID: <504814.r4074593069@nixpkgs.nixlore.dev>
In-Reply-To: <504814@nixpkgs.nixlore.dev>
References: <504814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504814#pullrequestreview-4074593069
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Message search for encrypted messages is broken, probably related to the seshat changes.
```
Message search
Message search initialisation failed
Error opening the database: DatabaseError(QueryReturnedNoRows)
```

EDIT: The fix is to add back `LD_PRELOAD` for `sqlcipher` in the wrapper.
