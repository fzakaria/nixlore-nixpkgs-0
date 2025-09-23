From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-deny: 0.18.4 -> 0.18.5
Date: Tue, 23 Sep 2025 14:25:39 +0000
Message-ID: <445271.c3324265740@nixpkgs.nixlore.dev>
In-Reply-To: <445271@nixpkgs.nixlore.dev>
References: <445271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445271#issuecomment-3324265740
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 445271`
Commit: [`7bd2247fdf5cebaf9d90372dd5f0613002d57904`](https://github.com/NixOS/nixpkgs/commit/7bd2247fdf5cebaf9d90372dd5f0613002d57904) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7bd2247fdf5cebaf9d90372dd5f0613002d57904..pull/445271/head))
Merge: [`ca960bf033f4184d397ac4a9df88a89d20b3e067`](https://github.com/NixOS/nixpkgs/commit/ca960bf033f4184d397ac4a9df88a89d20b3e067)

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/17946691467

---
### `x86_64-linux`

  :x: 1 package failed to build:

- servo

  :white_check_mark: 1 package built:

- cargo-deny

---

Error logs: `x86_64-linux`

servo
<pre>    |
68  |         pub(crate) fn $task_source(&amp;$self) -&gt; TaskSource&lt;&#x27;_&gt; {
    |                                                         ++++

warning: hiding a lifetime that&#x27;s elided elsewhere is confusing
  --&gt; components/script/xpath/context.rs:63:45
   |
63 |     pub(crate) fn subcontext_iter_for_nodes(&amp;self) -&gt; EvalNodesetIter {
   |                                             ^^^^^     --------------- the same lifetime is hidden here
   |                                             |
   |                                             the lifetime is elided here
   |
   = help: the same lifetime is referred to in inconsistent ways, making the signature confusing
help: use `&#x27;_` for type paths
   |
63 |     pub(crate) fn subcontext_iter_for_nodes(&amp;self) -&gt; EvalNodesetIter&lt;&#x27;_&gt; {
   |                                                                      ++++

warning: `script` (lib) generated 100 warnings
error: could not compile `script` (lib) due to 1 previous error; 100 warnings emitted</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- servo

  :white_check_mark: 1 package built:

- cargo-deny

---

Error logs: `aarch64-linux`

servo
<pre>    |
68  |         pub(crate) fn $task_source(&amp;$self) -&gt; TaskSource&lt;&#x27;_&gt; {
    |                                                         ++++

warning: hiding a lifetime that&#x27;s elided elsewhere is confusing
  --&gt; components/script/xpath/context.rs:63:45
   |
63 |     pub(crate) fn subcontext_iter_for_nodes(&amp;self) -&gt; EvalNodesetIter {
   |                                             ^^^^^     --------------- the same lifetime is hidden here
   |                                             |
   |                                             the lifetime is elided here
   |
   = help: the same lifetime is referred to in inconsistent ways, making the signature confusing
help: use `&#x27;_` for type paths
   |
63 |     pub(crate) fn subcontext_iter_for_nodes(&amp;self) -&gt; EvalNodesetIter&lt;&#x27;_&gt; {
   |                                                                      ++++

warning: `script` (lib) generated 100 warnings
error: could not compile `script` (lib) due to 1 previous error; 100 warnings emitted</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- servo

  :white_check_mark: 1 package built:

- cargo-deny

---

Error logs: `x86_64-darwin`

servo
<pre>    |
68  |         pub(crate) fn $task_source(&amp;$self) -&gt; TaskSource&lt;&#x27;_&gt; {
    |                                                         ++++

warning: hiding a lifetime that&#x27;s elided elsewhere is confusing
  --&gt; components/script/xpath/context.rs:63:45
   |
63 |     pub(crate) fn subcontext_iter_for_nodes(&amp;self) -&gt; EvalNodesetIter {
   |                                             ^^^^^     --------------- the same lifetime is hidden here
   |                                             |
   |                                             the lifetime is elided here
   |
   = help: the same lifetime is referred to in inconsistent ways, making the signature confusing
help: use `&#x27;_` for type paths
   |
63 |     pub(crate) fn subcontext_iter_for_nodes(&amp;self) -&gt; EvalNodesetIter&lt;&#x27;_&gt; {
   |                                                                      ++++

warning: `script` (lib) generated 100 warnings
error: could not compile `script` (lib) due to 1 previous error; 100 warnings emitted</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- servo

  :white_check_mark: 1 package built:

- cargo-deny

---

Error logs: `aarch64-darwin`

servo
<pre>    |
68  |         pub(crate) fn $task_source(&amp;$self) -&gt; TaskSource&lt;&#x27;_&gt; {
    |                                                         ++++

warning: hiding a lifetime that&#x27;s elided elsewhere is confusing
  --&gt; components/script/xpath/context.rs:63:45
   |
63 |     pub(crate) fn subcontext_iter_for_nodes(&amp;self) -&gt; EvalNodesetIter {
   |                                             ^^^^^     --------------- the same lifetime is hidden here
   |                                             |
   |                                             the lifetime is elided here
   |
   = help: the same lifetime is referred to in inconsistent ways, making the signature confusing
help: use `&#x27;_` for type paths
   |
63 |     pub(crate) fn subcontext_iter_for_nodes(&amp;self) -&gt; EvalNodesetIter&lt;&#x27;_&gt; {
   |                                                                      ++++

warning: `script` (lib) generated 100 warnings
error: could not compile `script` (lib) due to 1 previous error; 100 warnings emitted</pre>
