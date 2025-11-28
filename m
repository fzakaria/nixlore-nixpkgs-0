From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] nvme-rs: 0.2.0 -> 0.2.1
Date: Fri, 28 Nov 2025 21:16:06 +0000
Message-ID: <466061.c3590496312@nixpkgs.nixlore.dev>
In-Reply-To: <466061@nixpkgs.nixlore.dev>
References: <466061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466061#issuecomment-3590496312
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466061`
Commit: [`07ea3ed62a99ce49b7c1472e27b565ac2f840ec7`](https://github.com/NixOS/nixpkgs/commit/07ea3ed62a99ce49b7c1472e27b565ac2f840ec7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/07ea3ed62a99ce49b7c1472e27b565ac2f840ec7..pull/466061/head))
Merge: [`c32a3c3b785c1e40b097c7de6f7f138665fa7457`](https://github.com/NixOS/nixpkgs/commit/c32a3c3b785c1e40b097c7de6f7f138665fa7457)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/19773888162

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nvme-rs

---

Error logs: `x86_64-linux`

nvme-rs
<pre>   Compiling clap v4.5.53
   Compiling nvme-rs v0.2.1 (/build/source)
error[E0658]: `let` expressions in this position are unstable
   --&gt; src/main.rs:730:24
    |
730 |                     if let Some(ref email_config) = config.email
    |                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: see issue #53667 &lt;https://github.com/rust-lang/rust/issues/53667&gt; for more information

error[E0658]: `let` expressions in this position are unstable
   --&gt; src/main.rs:731:28
    |
731 |                         &amp;&amp; let Err(e) = send_email_alert(email_config, &amp;statuses)
    |                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: see issue #53667 &lt;https://github.com/rust-lang/rust/issues/53667&gt; for more information

For more information about this error, try `rustc --explain E0658`.
error: could not compile `nvme-rs` (bin &quot;nvme-rs&quot;) due to 2 previous errors</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nvme-rs

---

Error logs: `aarch64-linux`

nvme-rs
<pre>   Compiling clap v4.5.53
   Compiling nvme-rs v0.2.1 (/build/source)
error[E0658]: `let` expressions in this position are unstable
   --&gt; src/main.rs:730:24
    |
730 |                     if let Some(ref email_config) = config.email
    |                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: see issue #53667 &lt;https://github.com/rust-lang/rust/issues/53667&gt; for more information

error[E0658]: `let` expressions in this position are unstable
   --&gt; src/main.rs:731:28
    |
731 |                         &amp;&amp; let Err(e) = send_email_alert(email_config, &amp;statuses)
    |                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: see issue #53667 &lt;https://github.com/rust-lang/rust/issues/53667&gt; for more information

For more information about this error, try `rustc --explain E0658`.
error: could not compile `nvme-rs` (bin &quot;nvme-rs&quot;) due to 2 previous errors</pre>
