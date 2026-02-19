From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] premake5: 5.0.0-beta4 -> 5.0.0-beta8
Date: Thu, 19 Feb 2026 21:34:43 +0000
Message-ID: <492252.c3930247134@nixpkgs.nixlore.dev>
In-Reply-To: <492252@nixpkgs.nixlore.dev>
References: <492252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492252#issuecomment-3930247134
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 492252`
Commit: `2d4713043d9fba7b09b4fd08b3c03f5c6944dcdf`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- yojimbo

  :x: 1 package failed to build:

- zeroad-unwrapped

  :white_check_mark: 2 packages built:

- edopro
- premake5

---

Error logs: `x86_64-linux`

zeroad-unwrapped
<pre>      |                                 ~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
FCollada/FMath/FMTree.h:28:15: note: &#x27;class fm::pair&lt;_xmlNode*, unsigned int&gt;&#x27; declared here
   28 |         class pair
      |               ^~~~
FCollada/FMath/FMArray.h:354:37: warning: implicitly-declared &#x27;constexpr fm::pair&lt;_xmlNode*, unsigned int&gt;&amp; fm::pair&lt;_xmlNode*, unsigned int&gt;::operator=(const fm::pair&lt;_xmlNode*, unsigned int&gt;&amp;)&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wdeprecated-copy-Wdeprecated-copy8;;]
  354 |                                 *it = item;
      |                                 ~~~~^~~~~~
FCollada/FMath/FMTree.h:44:17: note: because &#x27;fm::pair&lt;_xmlNode*, unsigned int&gt;&#x27; has user-provided &#x27;fm::pair&lt;_Kty, _Ty&gt;::pair(const fm::pair&lt;_Kty, _Ty&gt;&amp;) [with _Kty = _xmlNode*; _Ty = unsigned int]&#x27;
   44 |                 pair(const pair&amp; p) : first(p.first), second(p.second) {}
      |                 ^~~~
output/libFColladaSR.a
Done.
/build/0ad-0.27.1
/build/0ad-0.27.1/build/workspaces /build/0ad-0.27.1

Premake args:  --with-system-cxxtest --with-system-nvtt --with-system-mozjs --bindir=/nix/store/nhyhqpqrcszwka3hhvdlcp31c20pk4y4-0ad-0.27.1/bin --libdir=/nix/store/nhyhqpqrcszwka3hhvdlcp31c20pk4y4-0ad-0.27.1/lib/0ad --without-tests
** Warning: gmake2 has been renamed to gmake. Use gmake to generate makefiles instead.
Premake action &#x27;gmake&#x27; is no longer supported by pyrogenesis, use &#x27;gmake2&#x27;
Example: &#x27;premake5 --file=build/premake/premake5.lua gmake2&#x27;
ERROR: Premake failed</pre>
