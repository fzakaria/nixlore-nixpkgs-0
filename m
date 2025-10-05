From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccache: 4.11.3 -> 4.12.1
Date: Sun, 05 Oct 2025 14:07:32 +0000
Message-ID: <448742.c3369083163@nixpkgs.nixlore.dev>
In-Reply-To: <448742@nixpkgs.nixlore.dev>
References: <448742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448742#issuecomment-3369083163
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448742`
Commit: [`417a913d04ade2529aa98ca4103f97e10b45db01`](https://github.com/NixOS/nixpkgs/commit/417a913d04ade2529aa98ca4103f97e10b45db01) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/417a913d04ade2529aa98ca4103f97e10b45db01..pull/448742/head))
Merge: [`5cb7de775a328d66c34cb9a06709a999f1601c8e`](https://github.com/NixOS/nixpkgs/commit/5cb7de775a328d66c34cb9a06709a999f1601c8e)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18259152045

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- ccache
- ccache.man
- ccacheStdenv
- ccacheWrapper

---

Error logs: `x86_64-linux`

ccache
<pre>	  9 - test.color_diagnostics (Skipped)
	 11 - test.debug_compilation_dir (Skipped)
	 19 - test.ivfsoverlay (Skipped)
	 21 - test.modules (Skipped)
	 22 - test.multi_arch (Skipped)
	 25 - test.nvcc (Skipped)
	 26 - test.nvcc_direct (Skipped)
	 27 - test.nvcc_ldir (Skipped)
	 28 - test.pch (Skipped)
	 30 - test.profiling_clang (Skipped)
	 33 - test.profiling_hip_clang (Skipped)
	 37 - test.remote_http (Skipped)
	 39 - test.remote_redis (Skipped)
	 40 - test.remote_redis_unix (Skipped)
	 42 - test.sanitize_blacklist (Skipped)
	 43 - test.serialize_diagnostics (Skipped)

The following tests FAILED:
	  2 - test.base (Failed)
Errors while running CTest</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- ccache
- ccache.man
- ccacheStdenv
- ccacheWrapper

---

Error logs: `aarch64-linux`

ccache
<pre>	  9 - test.color_diagnostics (Skipped)
	 11 - test.debug_compilation_dir (Skipped)
	 19 - test.ivfsoverlay (Skipped)
	 21 - test.modules (Skipped)
	 22 - test.multi_arch (Skipped)
	 25 - test.nvcc (Skipped)
	 26 - test.nvcc_direct (Skipped)
	 27 - test.nvcc_ldir (Skipped)
	 28 - test.pch (Skipped)
	 30 - test.profiling_clang (Skipped)
	 33 - test.profiling_hip_clang (Skipped)
	 37 - test.remote_http (Skipped)
	 39 - test.remote_redis (Skipped)
	 40 - test.remote_redis_unix (Skipped)
	 42 - test.sanitize_blacklist (Skipped)
	 43 - test.serialize_diagnostics (Skipped)

The following tests FAILED:
	  2 - test.base (Failed)
Errors while running CTest</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- ccache
- ccache.man
- ccacheStdenv
- ccacheWrapper

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- ccache
- ccache.man
- ccacheStdenv
- ccacheWrapper
