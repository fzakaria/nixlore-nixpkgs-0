From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages.net-imap: 0.5.12 -> 0.6.6
Date: Sat, 01 Aug 2026 13:09:22 +0000
Message-ID: <547348.r4834709939@nixpkgs.nixlore.dev>
In-Reply-To: <547348@nixpkgs.nixlore.dev>
References: <547348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547348#pullrequestreview-4834709939
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, the build failure does not seem to be related.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 547348`
Commit: `5a2a3786fa0ab594fb3c479321d29112e98eb1d8`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- meli

  :white_check_mark: 33 packages built:

- aerc
- afew
- alot
- astroid
- haskellPackages.notmuch
- lieer
- muchsync
- mujmap
- neomutt
- notifymuch
- notmuch
- notmuch-addrlookup
- notmuch-mailmover
- python313Packages.notmuch
- python313Packages.notmuch2
- python314Packages.notmuch
- python314Packages.notmuch2
- rubyPackages.actionmailbox (rubyPackages_3_4.actionmailbox)
- rubyPackages.actionmailer (rubyPackages_3_4.actionmailer)
- rubyPackages.mail (rubyPackages_3_4.mail)
- rubyPackages.net-imap (rubyPackages_3_4.net-imap)
- rubyPackages.rails (rubyPackages_3_4.rails)
- rubyPackages_3_3.actionmailbox
- rubyPackages_3_3.actionmailer
- rubyPackages_3_3.mail
- rubyPackages_3_3.net-imap
- rubyPackages_3_3.rails
- rubyPackages_4_0.actionmailbox
- rubyPackages_4_0.actionmailer
- rubyPackages_4_0.mail
- rubyPackages_4_0.net-imap
- rubyPackages_4_0.rails
- vimPlugins.notmuch-vim

---

meli
<pre>test utilities::tests::test_utilities_text_input_field ... ok
test conf::tests::test_conf_config_parse ... ok
test accounts::tests::test_accounts_mailbox_by_path_error_msg ... ok
test sqlite3::tests::test_sqlite3_reindex ... ok

failures:

---- mail::compose::hooks::tests::test_draft_hook_missingattachmentwarn stdout ----

thread &#x27;mail::compose::hooks::tests::test_draft_hook_missingattachmentwarn&#x27; (4869) panicked at meli/src/state.rs:227:49:
called `Result::unwrap()` on an `Err` value: Error { summary: &quot;Could not preprocess configuration file&quot;, details: None, source: Some(Error { summary: &quot;&quot;, details: None, source: None, inner: Some(Error { summary: &quot;&quot;, details: None, source: None, inner: Some(Os { code: 2, kind: NotFound, message: &quot;No such file or directory&quot; }), related_path: Some(&quot;/build/.tmp6Wvjqv/E4FD0BC3EA03F2FE&quot;), kind: OSError(ENOENT) }), related_path: None, kind: External }), inner: None, related_path: Some(&quot;/build/.tmp6Wvjqv/E4FD0BC3EA03F2FE&quot;), kind: Configuration }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    mail::compose::hooks::tests::test_draft_hook_missingattachmentwarn

test result: FAILED. 49 passed; 1 failed; 1 ignored; 0 measured; 0 filtered out; finished in 0.24s

error: test failed, to rerun pass `-p meli --lib`</pre>

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
