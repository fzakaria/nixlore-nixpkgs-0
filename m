From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: use -std=c23 when cross compiling with clang
Date: Sun, 01 Mar 2026 21:58:58 +0000
Message-ID: <491436.c3981121098@nixpkgs.nixlore.dev>
In-Reply-To: <491436@nixpkgs.nixlore.dev>
References: <491436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491436#issuecomment-3981121098
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the darwin ofborg will never run, I tested this myself:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 491436 --package bash`
Commit: `25b049670b978568f6fe7f32a0fbb8c9f5f30661`

---
### `aarch64-darwin`

  :white_check_mark: 5 packages built:

- bash
- bash.dev (bash.dev.dev, bash.dev.doc, bash.dev.info, bash.dev.man)
- bash.doc (bash.doc.dev, bash.doc.doc, bash.doc.info, bash.doc.man)
- bash.info (bash.info.dev, bash.info.doc, bash.info.info, bash.info.man)
- bash.man (bash.man.dev, bash.man.doc, bash.man.info, bash.man.man)
