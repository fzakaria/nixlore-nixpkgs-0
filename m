From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrizer: 0.3 -> 0.4
Date: Fri, 16 Jan 2026 01:35:49 +0000
Message-ID: <475044.c3757681943@nixpkgs.nixlore.dev>
In-Reply-To: <475044@nixpkgs.nixlore.dev>
References: <475044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475044#issuecomment-3757681943
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475044`
Commit: [`842d69961fd3c79f8640a9d2c8a26f224b765860`](https://github.com/NixOS/nixpkgs/commit/842d69961fd3c79f8640a9d2c8a26f224b765860) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/842d69961fd3c79f8640a9d2c8a26f224b765860..pull/475044/head))
Merge: [`c02d7d1fde541cc67f1dc6f517bd4deffcf22420`](https://github.com/NixOS/nixpkgs/commit/c02d7d1fde541cc67f1dc6f517bd4deffcf22420)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/21052292234

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- wivrn
- xrizer

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- wivrn
- xrizer

---

Error logs: `aarch64-linux`

xrizer
<pre>               found reference `&amp;Vec&lt;i8&gt;`
note: method defined here
   --&gt; /build/rustc-1.91.1-src/library/core/src/slice/mod.rs:3855:18

error[E0308]: mismatched types
   --&gt; fakexr/src/monado_xdev.rs:123:26
    |
123 |         .copy_from_slice(&amp;serial_bytes.iter().map(|i| *i as i8).collect::&lt;Vec&lt;_&gt;&gt;());
    |          --------------- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ expected `&amp;[u8]`, found `&amp;Vec&lt;i8&gt;`
    |          |
    |          arguments to this method are incorrect
    |
    = note: expected reference `&amp;[u8]`
               found reference `&amp;Vec&lt;i8&gt;`
note: method defined here
   --&gt; /build/rustc-1.91.1-src/library/core/src/slice/mod.rs:3855:18

For more information about this error, try `rustc --explain E0308`.
error: could not compile `fakexr` (lib) due to 2 previous errors
warning: build failed, waiting for other jobs to finish...</pre>
