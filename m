From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prek: init at 0.1.6
Date: Mon, 08 Sep 2025 15:05:22 +0000
Message-ID: <436754.c3266756419@nixpkgs.nixlore.dev>
In-Reply-To: <436754@nixpkgs.nixlore.dev>
References: <436754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436754#issuecomment-3266756419
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436754`
Commit: `80dc693f65bd069e52bd3789444ecd14c1644415`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- prek

---

Error logs: `aarch64-darwin`

prek
<pre>failures:
    pygrep::basic_case_sensitive
    pygrep::case_insensitive
    pygrep::case_insensitive_multiline
    pygrep::complex_regex_patterns
    pygrep::invalid_args
    pygrep::invalid_regex
    pygrep::multiline_mode
    pygrep::negate_mode
    pygrep::negate_multiline_mode
    pygrep::pattern_not_found
    pygrep::python_regex_quirks
    python::additional_dependencies
    python::can_not_download
    python::hook_stderr
    python::language_version

test result: FAILED. 3 passed; 15 failed; 0 ignored; 0 measured; 9 filtered out; finished in 0.27s

error: test failed, to rerun pass `--test languages`</pre>
