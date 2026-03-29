From: "belamu" <belamu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.skanlite: crash with "Could not register app ID"
Date: Sun, 29 Mar 2026 09:40:49 +0000
Message-ID: <504647.c4149799551@nixpkgs.nixlore.dev>
In-Reply-To: <504647@nixpkgs.nixlore.dev>
References: <504647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504647#issuecomment-4149799551
X-GitHub-Login: belamu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe important for the context: I tried using skanlite because simple-scan that I have usually used, did not start:
- I scanned several documents successfully as usual
- I aborted and restarted one scan because I wanted to switch to black-and-white scan
- it never started the scan. I hence closed simple-scan.
- when trying to start simple-scan I got error 
```console
[+0.00s] DEBUG: simple-scan.vala:2022: Starting simple-scan 49.1, PID=17776
Failed to register: Timeout was reached
```
