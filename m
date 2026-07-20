From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitMinimal: disable yet another flaky test
Date: Mon, 20 Jul 2026 14:48:10 +0000
Message-ID: <542558.c5023583745@nixpkgs.nixlore.dev>
In-Reply-To: <542558@nixpkgs.nixlore.dev>
References: <542558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542558#issuecomment-5023583745
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the test log:

```
make -C t/ all
make[1]: Entering directory '/build/git-2.54.0/t'
rm -f -r 'test-results'
*** prove (shell & unit tests) ***
No saved state, selection will be empty
t0013-sha1dc.sh .................................... ok
t0005-signals.sh ................................... ok
t0004-unwritable.sh ................................ ok
t0018-advice.sh .................................... ok
t0017-env-helper.sh ................................ ok
t0009-git-dir-validation.sh ........................ ok
t0002-gitfile.sh ................................... ok
t0007-git-var.sh ................................... ok
t0022-crlf-rename.sh ............................... ok
t0024-crlf-archive.sh .............................. ok
t0023-crlf-am.sh ................................... ok
t0019-json-writer.sh ............................... ok
t0025-crlf-renormalize.sh .......................... ok
t0014-alias.sh ..................................... ok
t0026-eol-config.sh ................................ ok
t0029-core-unsetenvvars.sh ......................... skipped: skipping Windows-specific tests
t0034-root-safe-directory.sh ....................... skipped: You must set env var GIT_TEST_ALLOW_SUDO=YES in order to run this test
t0031-lockfile-pid.sh .............................. ok
t0006-date.sh ...................................... ok
t0051-windows-named-pipe.sh ........................ skipped: skipping Windows-specific tests
t0041-usage.sh ..................................... ok
t0035-safe-bare-repository.sh ...................... ok
t0050-filesystem.sh ................................ Dubious, test returned 1 (wstat 256, 0x100)
All 13 subtests passed 
	(less 5 skipped subtests: 8 okay)
	(1 TODO test unexpectedly succeeded)
t0055-beyond-symlinks.sh ........................... ok
t0020-crlf.sh ...................................... ok
t0030-stripspace.sh ................................ ok
t0056-git-C.sh ..................................... ok
t0033-safe-directory.sh ............................ ok
t0062-revision-walking.sh .......................... ok
t0040-parse-options.sh ............................. ok
t0066-dir-iterator.sh .............................. ok
t0067-parse_pathspec_file.sh ....................... ok
t0080-unit-test-output.sh .......................... ok
t0061-run-command.sh ............................... ok
t0070-fundamental.sh ............................... ok
t0003-attributes.sh ................................ ok
t0028-working-tree-encoding.sh ..................... ok
t0071-sort.sh ...................................... ok
t0092-diagnose.sh .................................. ok
t0068-for-each-repo.sh ............................. ok
t0091-bugreport.sh ................................. ok
t0012-help.sh ...................................... ok
t0081-find-pack.sh ................................. ok
t0095-bloom.sh ..................................... ok
t0101-at-syntax.sh ................................. ok
t0202-gettext-perl.sh .............................. skipped: skipping perl interface tests, perl not available
t0200-gettext-basic.sh ............................. ok
t0201-gettext-fallbacks.sh ......................... ok
t0203-gettext-setlocale-sanity.sh .................. ok
t0204-gettext-reencode-sanity.sh ................... ok
t0100-previous.sh .................................. ok
t0213-trace2-ancestry.sh ........................... ok
t0001-init.sh ...................................... ok
t0210-trace2-normal.sh ............................. ok
t0212-trace2-event.sh .............................. ok
t0060-path-utils.sh ................................ ok
t0411-clone-from-partial.sh ........................ ok
t0500-progress-display.sh .......................... ok
t0211-trace2-perf.sh ............................... ok
t0090-cache-tree.sh ................................ ok
t0611-reftable-httpd.sh ............................ skipped: no web server found at ''
t0612-reftable-jgit-compatibility.sh ............... skipped: skipping reftable JGit tests; JGit is not present in PATH
t0300-credentials.sh ............................... ok
t0302-credential-store.sh .......................... ok
t0614-reftable-fsck.sh ............................. ok
t0613-reftable-write-options.sh .................... ok
t1003-read-tree-prefix.sh .......................... ok
t0303-credential-external.sh ....................... ok
t1005-read-tree-reset.sh ........................... ok
t0008-ignores.sh ................................... ok
t0010-racy-git.sh .................................. ok
t0301-credential-cache.sh .......................... ok
t1008-read-tree-overlay.sh ......................... ok
t1004-read-tree-m-u-wf.sh .......................... ok
```
