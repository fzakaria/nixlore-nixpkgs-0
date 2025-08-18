From: "xavwe" <xavwe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-nerdy: init at 0.0.8
Date: Mon, 18 Aug 2025 23:22:47 +0000
Message-ID: <434862.c3198702872@nixpkgs.nixlore.dev>
In-Reply-To: <434862@nixpkgs.nixlore.dev>
References: <434862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434862#issuecomment-3198702872
X-GitHub-Login: xavwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 434862`
Commit: [`796aafaa77ed4a6c143d31c246e690afc7009ac0`](https://github.com/NixOS/nixpkgs/commit/796aafaa77ed4a6c143d31c246e690afc7009ac0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/796aafaa77ed4a6c143d31c246e690afc7009ac0..pull/434862/head))
Merge: [`e79580386da3a888a93670784de7e13bfb84c0df`](https://github.com/NixOS/nixpkgs/commit/e79580386da3a888a93670784de7e13bfb84c0df)

Logs: https://github.com/xavwe/nixpkgs-review-gha/actions/runs/17054822204

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rofi-nerdy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rofi-nerdy

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- rofi-nerdy

---

Error logs: `x86_64-darwin`

rofi-nerdy
<pre>  = note: Undefined symbols for architecture x86_64:
            &quot;_helper_token_match&quot;, referenced from:
                rofi_mode::token_match::h48747ed0018186ce in rofi_nerdy.rofi_nerdy.dda2c1d62d2e7f0d-cgu.0.rcgu.o
            &quot;_mode_get_private_data&quot;, referenced from:
                rofi_mode::get_message::h2da5383e07abb1aa in rofi_nerdy.rofi_nerdy.dda2c1d62d2e7f0d-cgu.0.rcgu.o
                rofi_mode::token_match::h48747ed0018186ce in rofi_nerdy.rofi_nerdy.dda2c1d62d2e7f0d-cgu.0.rcgu.o
                rofi_mode::get_completion::hdbf30662bf38f2e1 in rofi_nerdy.rofi_nerdy.dda2c1d62d2e7f0d-cgu.0.rcgu.o
                rofi_mode::get_num_entries::h93e537ca6dd920e7 in rofi_nerdy.rofi_nerdy.dda2c1d62d2e7f0d-cgu.0.rcgu.o
                rofi_mode::preprocess_input::h280243498187c995 in rofi_nerdy.rofi_nerdy.dda2c1d62d2e7f0d-cgu.0.rcgu.o
                rofi_mode::get_display_value::h36c7f508169731cf in rofi_nerdy.rofi_nerdy.dda2c1d62d2e7f0d-cgu.0.rcgu.o
                rofi_mode::init::h0c13e18d3f676161 in rofi_nerdy.rofi_nerdy.dda2c1d62d2e7f0d-cgu.0.rcgu.o
                ...
            &quot;_mode_set_private_data&quot;, referenced from:
                rofi_mode::init::h0c13e18d3f676161 in rofi_nerdy.rofi_nerdy.dda2c1d62d2e7f0d-cgu.0.rcgu.o
                rofi_mode::destroy::hd46d409fd7b6d87e in rofi_nerdy.rofi_nerdy.dda2c1d62d2e7f0d-cgu.0.rcgu.o
          ld: symbol(s) not found for architecture x86_64
          clang: error: linker command failed with exit code 1 (use -v to see invocation)

error: could not compile `rofi-nerdy` (lib) due to 1 previous error</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- rofi-nerdy

---

Error logs: `aarch64-darwin`

rofi-nerdy
<pre>  = note: Undefined symbols for architecture arm64:
            &quot;_helper_token_match&quot;, referenced from:
                rofi_mode::token_match::h71a607ab83a38f00 in rofi_nerdy.rofi_nerdy.bef9b8035ee2376-cgu.0.rcgu.o
            &quot;_mode_get_private_data&quot;, referenced from:
                rofi_mode::get_message::hd7664a02b08571f4 in rofi_nerdy.rofi_nerdy.bef9b8035ee2376-cgu.0.rcgu.o
                rofi_mode::token_match::h71a607ab83a38f00 in rofi_nerdy.rofi_nerdy.bef9b8035ee2376-cgu.0.rcgu.o
                rofi_mode::get_completion::h6c33330b7716e2e9 in rofi_nerdy.rofi_nerdy.bef9b8035ee2376-cgu.0.rcgu.o
                rofi_mode::get_num_entries::h2718273f062435d1 in rofi_nerdy.rofi_nerdy.bef9b8035ee2376-cgu.0.rcgu.o
                rofi_mode::preprocess_input::h2b9f2d9be90853f3 in rofi_nerdy.rofi_nerdy.bef9b8035ee2376-cgu.0.rcgu.o
                rofi_mode::get_display_value::h7c55d69972f1aa39 in rofi_nerdy.rofi_nerdy.bef9b8035ee2376-cgu.0.rcgu.o
                rofi_mode::init::h513d81d8a55fa141 in rofi_nerdy.rofi_nerdy.bef9b8035ee2376-cgu.0.rcgu.o
                ...
            &quot;_mode_set_private_data&quot;, referenced from:
                rofi_mode::init::h513d81d8a55fa141 in rofi_nerdy.rofi_nerdy.bef9b8035ee2376-cgu.0.rcgu.o
                rofi_mode::destroy::hda5ea92a271ee37c in rofi_nerdy.rofi_nerdy.bef9b8035ee2376-cgu.0.rcgu.o
          ld: symbol(s) not found for architecture arm64
          clang: error: linker command failed with exit code 1 (use -v to see invocation)

error: could not compile `rofi-nerdy` (lib) due to 1 previous error</pre>
