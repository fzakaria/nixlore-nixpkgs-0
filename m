From: "emmertex" <emmertex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux kernel 6.18.3: MT7925 WiFi driver missing (regression from 6.18.2)
Date: Wed, 04 Feb 2026 05:18:25 +0000
Message-ID: <477924.c3845393077@nixpkgs.nixlore.dev>
In-Reply-To: <477924@nixpkgs.nixlore.dev>
References: <477924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477924#issuecomment-3845393077
X-GitHub-Login: emmertex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more info

```
[   17.049498] mt7925e 0000:c1:00.0: Message 00020016 (seq 14) timeout
[   18.366645] mt7925e 0000:c1:00.0: driver own failed
[   21.468688] mt7925e 0000:c1:00.0: Message 00000010 (seq 15) timeout
[   21.468742] mt7925e 0000:c1:00.0: Failed to get patch semaphore
```

Also on ZBook Ultra G1a
