From: "atomicptr" <atomicptr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] odin: dev-2026-07a -> dev-2026-09, ols: dev-2026-06 -> dev-2026-08, temp fix for new asm syntax
Date: Thu, 03 Sep 2026 14:17:47 +0000
Message-ID: <549934.c5527150462@nixpkgs.nixlore.dev>
In-Reply-To: <549934@nixpkgs.nixlore.dev>
References: <549934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549934#issuecomment-5527150462
X-GitHub-Login: atomicptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 549934`
Commit: `25ee4684717005ea03f16db3b7f65ea8e111d4e9`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ols

  :white_check_mark: 1 package built:

- odin

---

ols
<pre>	              ^

/build/source/src/odin/printer/visit.odin(1444:18) Error: &#x27;v&#x27; of type &#x27;Any_Node&#x27; has no field &#x27;constraints_string&#x27;
	visit_expr(p, v.constraints_string),
	              ^

/build/source/src/server/completion.odin(1912:12) Error: Cannot convert untyped value &#x27;0&#x27; to &#x27;Error&#x27; from &#x27;untyped integer&#x27; - Did you want &#x27;nil&#x27;?
	if err != 0 {
	          ^
&#x27;Error&#x27; is a union which only accepts the following types:
	&#x27;General_Error&#x27;, &#x27;Error&#x27;, &#x27;Allocator_Error&#x27;, or &#x27;Errno&#x27;
/build/source/src/server/completion.odin(1916:70) Error: Cannot convert untyped value &#x27;0&#x27; to &#x27;Error&#x27; from &#x27;untyped integer&#x27; - Did you want &#x27;nil&#x27;?
	... s, err := os.read_dir(fh, 0, context.temp_allocator); err == 0 {
	                                                                 ^
&#x27;Error&#x27; is a union which only accepts the following types:
	&#x27;General_Error&#x27;, &#x27;Error&#x27;, &#x27;Allocator_Error&#x27;, or &#x27;Errno&#x27;
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install: cannot stat &#x27;ols&#x27;: No such file or directory
install: cannot stat &#x27;odinfmt&#x27;: No such file or directory</pre>
