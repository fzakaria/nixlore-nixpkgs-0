From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siril: add Python to the runtime PATH
Date: Fri, 09 Oct 2026 19:09:12 +0000
Message-ID: <560193.r5474294448@nixpkgs.nixlore.dev>
In-Reply-To: <560193@nixpkgs.nixlore.dev>
References: <560193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560193#pullrequestreview-5474294448
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nice, I don't know if it is working better now, but I deleted the .local/share/siril/venv/ directory and it was recreated with a current python. When starting the first time, it will create a venv in .local/share/siril/venv/ and there it will have a symlink to a specific python version valid at that time. This works as long as this python version is available, but could break when that python is garbage collected. This does not need to be addressed here, but maybe you have an idea. (The behavior was the same before if it found a global python).

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560193`
Commit: `c664a9b7dd7d6efa1aae3608568b4c39eb0c542d`

---
### `x86_64-linux`

  ✅ 1 package built:

- siril

Reviewed-by: returntoreality <returntoreality@users.noreply.github.com>
