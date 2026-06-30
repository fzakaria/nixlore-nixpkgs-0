From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: 1.25.1 -> 1.26.0
Date: Tue, 30 Jun 2026 15:39:26 +0000
Message-ID: <536745.c4845318959@nixpkgs.nixlore.dev>
In-Reply-To: <536745@nixpkgs.nixlore.dev>
References: <536745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536745#issuecomment-4845318959
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 536745`
Commit: `9da04c383c236f262f21f1ca380cb450308c7a4f`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- starship

---

starship
<pre>[TRACE] - (starship::modules::time): Timer module is enabled with format string: %Q
[TRACE] - (starship::config): No color palette specified, using defaults
[TRACE] - (starship::config): Parsing color_string: yellow
[TRACE] - (starship::config): Read predefined color: yellow
[TRACE] - (starship::modules): Took 20.509µs to compute module &quot;time&quot;

thread &#x27;modules::time::tests::module_tz_identifier&#x27; (9946) panicked at src/modules/time.rs:651:9:
assertion `left == right` failed: Uses IANA timezone identifier
  left: Some(&quot;at \u{1b}[1;33m+0000\u{1b}[0m &quot;)
 right: Some(&quot;at \u{1b}[1;33mAmerica/New_York\u{1b}[0m &quot;)

failures:
    modules::time::tests::module_tz
    modules::time::tests::module_tz_abbreviation
    modules::time::tests::module_tz_identifier

test result: FAILED. 1233 passed; 3 failed; 39 ignored; 0 measured; 0 filtered out; finished in 1.26s

error: test failed, to rerun pass `--lib`</pre>
