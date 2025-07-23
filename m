From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tup: fuse readirplus patch
Date: Wed, 23 Jul 2025 12:34:24 +0000
Message-ID: <427602.c3107855883@nixpkgs.nixlore.dev>
In-Reply-To: <427602@nixpkgs.nixlore.dev>
References: <427602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427602#issuecomment-3107855883
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427602`

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/16470675920

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 3 packages built:

- tup
- tup.bin
- tup.man

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 3 packages built:

- tup
- tup.bin
- tup.man

---
### `x86_64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- tup
- tup.bin
- tup.man

---

Error logs: `x86_64-darwin`

tup
<pre>  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_match.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_match_data.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_newline.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_ord2utf.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_pattern_info.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_script_run.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_serialize.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_string_utils.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_study.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_substitute.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_substring.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_tables.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_ucd.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_valid_utf.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_xclass.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/tup/server/fuse_fs.c
../src/tup/server/fuse_fs.c:1483:29: error: use of undeclared identifier 'FUSE_CAP_READDIRPLUS'
 1483 |         conn->want = conn->want & ~FUSE_CAP_READDIRPLUS;
      |                                    ^
1 error generated.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- tup
- tup.bin
- tup.man

---

Error logs: `aarch64-darwin`

tup
<pre>  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_match.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_match_data.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_newline.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_ord2utf.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_pattern_info.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_script_run.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_serialize.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_string_utils.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_study.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_substitute.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_substring.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_tables.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_ucd.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_valid_utf.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_xclass.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/tup/server/fuse_fs.c
../src/tup/server/fuse_fs.c:1483:29: error: use of undeclared identifier 'FUSE_CAP_READDIRPLUS'
 1483 |         conn->want = conn->want & ~FUSE_CAP_READDIRPLUS;
      |                                    ^
1 error generated.</pre>
