From: "atomicptr" <atomicptr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] odin: dev-2026-11a -> dev-2026-12, ols: patch compatibility with odin dev-2026-12
Date: Tue, 01 Dec 2026 15:05:26 +0000
Message-ID: <596083.c7315327791@nixpkgs.nixlore.dev>
In-Reply-To: <596083@nixpkgs.nixlore.dev>
References: <596083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596083#issuecomment-7315327791
X-GitHub-Login: atomicptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 596083`
Commit: `623b83e712ba08018086f8dacf02862c01764564`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- ols

  ✅ 1 package built:

- odin

---

ols
<pre>/build/source/src/server/when.odin(191:15) Error: Cannot assign value &#x27;unquoted&#x27; of type &#x27;Error&#x27; to &#x27;bool&#x27; in return statement
	return s, unquoted
	          ^~~~~~~^

/build/source/src/server/marshal.odin(272:56) Warning: &#x27;.(runtime.Type_Info_Enum)&#x27; on &#x27;runtime.Type_Info.variant&#x27; is deprecated as it now holds pointers; use &#x27;.(^runtime.Type_Info_Enum)&#x27;
	... time.type_info_base(info.index).variant.(runtime.Type_Info_Enum)
	                                             ^~~~~~~~~~~~~~~~~~~~~^

/build/source/src/server/marshal.odin(333:11) Warning: &#x27;case runtime.Type_Info_String&#x27; on &#x27;runtime.Type_Info.variant&#x27; is deprecated as it now holds pointers; use &#x27;case ^runtime.Type_Info_String&#x27;
	case runtime.Type_Info_String:
	     ^~~~~~~~~~~~~~~~~~~~~~~^

/build/source/src/server/marshal.odin(424:9) Warning: &#x27;case runtime.Type_Info_Integer&#x27; on &#x27;runtime.Type_Info.variant&#x27; is deprecated as it now holds pointers; use &#x27;case ^runtime.Type_Info_Integer&#x27;
	case runtime.Type_Info_Integer:
	     ^~~~~~~~~~~~~~~~~~~~~~~~^

Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install: cannot stat &#x27;ols&#x27;: No such file or directory
install: cannot stat &#x27;odinfmt&#x27;: No such file or directory</pre>
