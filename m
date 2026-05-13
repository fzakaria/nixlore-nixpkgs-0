From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: fix darwin build
Date: Wed, 13 May 2026 20:28:40 +0000
Message-ID: <519887.c4444954352@nixpkgs.nixlore.dev>
In-Reply-To: <519887@nixpkgs.nixlore.dev>
References: <519887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519887#issuecomment-4444954352
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519887`
Commit: [`7372590a440726afc70784af498d99f3ed9046b7`](https://github.com/NixOS/nixpkgs/commit/7372590a440726afc70784af498d99f3ed9046b7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7372590a440726afc70784af498d99f3ed9046b7..pull/519887/head))
Merge: [`bde7c97c35371d07d7c264a9992431be8e114555`](https://github.com/NixOS/nixpkgs/commit/bde7c97c35371d07d7c264a9992431be8e114555)

Logs: https://github.com/afh/nixpkgs-review-gha/actions/runs/25822665458

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- aerc
- meli

  :white_check_mark: 29 packages built:

- afew
- afew.dist
- afew.doc
- afew.man
- haskellPackages.notmuch
- haskellPackages.notmuch.doc
- lieer
- lieer.dist
- muchsync
- mujmap
- neomutt
- notifymuch
- notifymuch.dist
- notmuch
- notmuch-addrlookup
- notmuch-mailmover
- notmuch.bindingconfig
- notmuch.emacs
- notmuch.info
- notmuch.man
- notmuch.vim (vimPlugins.notmuch-vim, vimPlugins.notmuch-vim.bindingconfig, vimPlugins.notmuch-vim.emacs, vimPlugins.notmuch-vim.info, vimPlugins.notmuch-vim.man, vimPlugins.notmuch-vim.vim)
- python313Packages.notmuch
- python313Packages.notmuch.dist
- python313Packages.notmuch2
- python313Packages.notmuch2.dist
- python314Packages.notmuch
- python314Packages.notmuch.dist
- python314Packages.notmuch2
- python314Packages.notmuch2.dist

---

Error logs: `x86_64-darwin`

aerc
<pre>            	            	- },
            	            	- IMAP: (autoconfig.Credentials) {
            	            	-  Encryption: (autoconfig.encryption) 2,
            	            	-  Address: (string) (len=16) &quot;imap.mailbox.org&quot;,
            	            	-  Port: (int) 993,
            	            	-  Username: (string) (len=16) &quot;john@mailbox.org&quot;
            	            	- },
            	            	- SMTP: (autoconfig.Credentials) {
            	            	-  Encryption: (autoconfig.encryption) 1,
            	            	-  Address: (string) (len=16) &quot;smtp.mailbox.org&quot;,
            	            	-  Port: (int) 587,
            	            	-  Username: (string) (len=16) &quot;john@mailbox.org&quot;
            	            	- }
            	            	-})
            	            	+(*autoconfig.Config)(&lt;nil&gt;)

            	Test:       	TestAutoconfig/mailbox.org
FAIL
FAIL	git.sr.ht/~rjarry/aerc/lib/autoconfig	0.560s
FAIL</pre>

meli
<pre>
---- test_imap_watch stdout ----

thread &#x27;test_imap_watch&#x27; (240870) panicked at /nix/build/nix-6069-2102221844/meli-0.8.13-vendor/source-registry-0/rusty-fork-0.3.0/src/fork_test.rs:135:9:
child exited unsuccessfully with exit status: 70
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

running 1 test

thread &#x27;test_imap_watch&#x27; (240875) panicked at melib/tests/imap/main.rs:751:60:
called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    test_imap_watch

test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.05s

error: test failed, to rerun pass `-p melib --test imap`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- meli

  :white_check_mark: 30 packages built:

- aerc
- afew
- afew.dist
- afew.doc
- afew.man
- haskellPackages.notmuch
- haskellPackages.notmuch.doc
- lieer
- lieer.dist
- muchsync
- mujmap
- neomutt
- notifymuch
- notifymuch.dist
- notmuch
- notmuch-addrlookup
- notmuch-mailmover
- notmuch.bindingconfig
- notmuch.emacs
- notmuch.info
- notmuch.man
- notmuch.vim (vimPlugins.notmuch-vim, vimPlugins.notmuch-vim.bindingconfig, vimPlugins.notmuch-vim.emacs, vimPlugins.notmuch-vim.info, vimPlugins.notmuch-vim.man, vimPlugins.notmuch-vim.vim)
- python313Packages.notmuch
- python313Packages.notmuch.dist
- python313Packages.notmuch2
- python313Packages.notmuch2.dist
- python314Packages.notmuch
- python314Packages.notmuch.dist
- python314Packages.notmuch2
- python314Packages.notmuch2.dist

---

Error logs: `aarch64-darwin`

meli
<pre>
---- test_imap_watch stdout ----

thread &#x27;test_imap_watch&#x27; (166786) panicked at /nix/build/nix-13113-669677082/meli-0.8.13-vendor/source-registry-0/rusty-fork-0.3.0/src/fork_test.rs:135:9:
child exited unsuccessfully with exit status: 70
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

running 1 test

thread &#x27;test_imap_watch&#x27; (166790) panicked at melib/tests/imap/main.rs:751:60:
called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    test_imap_watch

test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.02s

error: test failed, to rerun pass `-p melib --test imap`</pre>
