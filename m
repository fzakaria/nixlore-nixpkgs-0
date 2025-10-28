From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckstation: 0.1-9669 -> latest rolling release; fix build
Date: Tue, 28 Oct 2025 23:05:17 +0000
Message-ID: <456015.r3391137512@nixpkgs.nixlore.dev>
In-Reply-To: <456015@nixpkgs.nixlore.dev>
References: <456015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456015#pullrequestreview-3391137512
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm seeing a warning in the log when launching a game, but otherwise working well.

`[   58.1861] E(CompileTransitionPipelines): Failed to compile transition shaders: Failed to load shaderc: Loading libshaderc_ds.so failed: libshaderc_ds.so: cannot open shared object file: No such file or directory`

## `nixpkgs-review` result for [#456015](https://github.com/NixOS/nixpkgs/pull/456015)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 456015`
Commit: [`44b51833dba37364261f151b72ad1807aaedeffc`](https://github.com/NixOS/nixpkgs/commit/44b51833dba37364261f151b72ad1807aaedeffc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/44b51833dba37364261f151b72ad1807aaedeffc..pull/456015/head))
Merge: [`1c271d8c09e939d0e77b89ae838610b0dc57c265`](https://github.com/NixOS/nixpkgs/commit/1c271d8c09e939d0e77b89ae838610b0dc57c265)

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/18891287992

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- duckstation

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- duckstation

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
