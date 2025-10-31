From: "hexadecimalDinosaur" <hexadecimalDinosaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] halloy: 2025.2 -> 2025.8
Date: Fri, 31 Oct 2025 17:34:42 +0000
Message-ID: <457312.c3474135162@nixpkgs.nixlore.dev>
In-Reply-To: <457312@nixpkgs.nixlore.dev>
References: <457312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457312#issuecomment-3474135162
X-GitHub-Login: hexadecimalDinosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 457312`
Commit: `daa03cde1a6974704bf399530079341683d1db1c`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- halloy

---

Error logs: `x86_64-linux`

halloy
<pre>    |
    = note: see issue #53667 &lt;https://github.com/rust-lang/rust/issues/53667&gt; for more information

   Compiling pathdiff v0.2.3
   Compiling pollster v0.4.0
   Compiling urlencoding v2.1.3
   Compiling halloy v0.1.0 (/build/source)
   Compiling open v5.3.2
   Compiling rodio v0.21.1
   Compiling notify-rust v4.11.7
   Compiling mundy v0.1.10
   Compiling uuid v1.17.0
   Compiling fern v0.7.1
   Compiling strsim v0.11.1
   Compiling humantime v2.2.0
   Compiling bytesize v2.0.1
   Compiling iced v0.14.0-dev (https://github.com/andymandias/iced?rev=6a215fa027ae7c8f5b2566c3af8d42aa0017971b#6a215fa0)
For more information about this error, try `rustc --explain E0658`.
error: could not compile `data` (lib) due to 48 previous errors
warning: build failed, waiting for other jobs to finish...</pre>
