From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.49.2 -> 0.50.0
Date: Sat, 07 Nov 2026 17:25:41 +0000
Message-ID: <582788.c6710637349@nixpkgs.nixlore.dev>
In-Reply-To: <582788@nixpkgs.nixlore.dev>
References: <582788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582788#issuecomment-6710637349
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
======================================================================
FAIL: test_dnd_kitten_overwrite_filesystem_aliases (kitty_tests.dnd_kitten.TestDnDKitten>
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/kitty/launcher/../../kitty_tests/dnd_kitten.py", line 260, in test>
    self.assertEqual(b'incoming' if accepted else b'original', f.read())
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: b'incoming' != b'original'

======================================================================
FAIL: test_dnd_kitten_overwrite_filesystem_aliases (kitty_tests.dnd_kitten.TestDnDKitten>
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/kitty/launcher/../../kitty_tests/dnd_kitten.py", line 260, in test>
    self.assertEqual(b'incoming' if accepted else b'original', f.read())
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: b'incoming' != b'original'

======================================================================
FAIL: test_dnd_kitten_overwrite_filesystem_aliases (kitty_tests.dnd_kitten.TestDnDKitten>
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/kitty/launcher/../../kitty_tests/dnd_kitten.py", line 260, in test>
    self.assertEqual(b'incoming' if accepted else b'original', f.read())
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: b'incoming' != b'original'

======================================================================
FAIL: test_dnd_kitten_overwrite_filesystem_aliases (kitty_tests.dnd_kitten.TestDnDKitten>
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/kitty/launcher/../../kitty_tests/dnd_kitten.py", line 260, in test>
    self.assertEqual(b'incoming' if accepted else b'original', f.read())
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: b'incoming' != b'original'
```

Not passing for me. Note: since the word ‘filesystem’ is listed, I am using ZFS.
