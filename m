From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glide-browser: init
Date: Sat, 09 May 2026 15:15:05 +0000
Message-ID: <447604.c4412842514@nixpkgs.nixlore.dev>
In-Reply-To: <447604@nixpkgs.nixlore.dev>
References: <447604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447604#issuecomment-4412842514
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was unable to build the latest commit:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 447604`
Commit: `10a68a7b3c8a8e8adb651ec8a1633c3237ee62fb`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- glide-browser
- glide-browser.debug

---

Error logs: `x86_64-linux`

glide-browser
<pre>|reverted:
|--- b/testing/mozharness/configs/openh264/macosx64-aarch64.py
|+++ a/testing/mozharness/configs/openh264/macosx64-aarch64.py
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
1 out of 1 hunk ignored
can&#x27;t find file to patch at input line 236
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|reverted:
|--- b/testing/mozharness/configs/openh264/macosx64.py
|+++ a/testing/mozharness/configs/openh264/macosx64.py
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
1 out of 1 hunk ignored</pre>
