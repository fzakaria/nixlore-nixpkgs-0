From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jansson: 2.14.1 -> 2.15.0
Date: Sat, 31 Jan 2026 16:36:52 +0000
Message-ID: <485646.r3732992415@nixpkgs.nixlore.dev>
In-Reply-To: <485646@nixpkgs.nixlore.dev>
References: <485646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485646#pullrequestreview-3732992415
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Upstream changes are minimal and non-breaking:

**New features:**
- Add realloc support via `json_set_alloc_funcs2`, `json_get_alloc_funcs2` (additive API)

**Optimizations:**
- Serialization performance improvements
- Reuse key length in pack/unpack
- Avoid duplicating string in json_dumps

**Build:**
- Use target-based cmake settings (PR #692 - this may allow removing the CMAKE_POLICY_VERSION_MINIMUM workaround)

Also fixed `rev` → `tag`.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
