From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eb-garamond: disable ttfautohint's GUI
Date: Thu, 27 Nov 2025 02:01:42 +0000
Message-ID: <463023.c3583922497@nixpkgs.nixlore.dev>
In-Reply-To: <463023@nixpkgs.nixlore.dev>
References: <463023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463023#issuecomment-3583922497
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463023`
Commit: [`5f5b7489a58c6aca6e4da0bc19a16ef50a0a80ae`](https://github.com/NixOS/nixpkgs/commit/5f5b7489a58c6aca6e4da0bc19a16ef50a0a80ae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5f5b7489a58c6aca6e4da0bc19a16ef50a0a80ae..pull/463023/head))
Merge: [`1b43ed797037cd39fc51eacb8cfe81115a2cb11c`](https://github.com/NixOS/nixpkgs/commit/1b43ed797037cd39fc51eacb8cfe81115a2cb11c)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/19722682411

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- eb-garamond

---

Error logs: `x86_64-darwin`

eb-garamond
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/2jq9gmysgwm5qh561dnrvnf25gddakjr-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Makefile:43: warning: overriding recipe for target &#x27;build&#x27;
Makefile:41: warning: ignoring old recipe for target &#x27;build&#x27;
Generating	build/EBGaramond08-Regular.otf
/nix/build/nix-7844-3163790417/source/tools/makefont.py:43: SyntaxWarning: invalid escape sequence &#x27;\d&#x27;
  inferred_style = re.search(&#x27;\d+-\w+&#x27;, font_source_name).group(0)
Traceback (most recent call last):
  File &quot;/nix/build/nix-7844-3163790417/source/tools/makefont.py&quot;, line 10, in &lt;module&gt;
    import fontforge
ModuleNotFoundError: No module named &#x27;fontforge&#x27;
make: *** [Makefile:49: build/EBGaramond08-Regular.otf] Error 1</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- eb-garamond

---

Error logs: `aarch64-darwin`

eb-garamond
<pre>source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Makefile:43: warning: overriding recipe for target &#x27;build&#x27;
Makefile:41: warning: ignoring old recipe for target &#x27;build&#x27;
Generating	build/EBGaramond08-Regular.otf
/nix/build/nix-5619-2638115152/source/tools/makefont.py:43: SyntaxWarning: invalid escape sequence &#x27;\d&#x27;
  inferred_style = re.search(&#x27;\d+-\w+&#x27;, font_source_name).group(0)
Traceback (most recent call last):
  File &quot;/nix/build/nix-5619-2638115152/source/tools/makefont.py&quot;, line 10, in &lt;module&gt;
    import fontforge
ModuleNotFoundError: No module named &#x27;fontforge&#x27;
make: *** [Makefile:49: build/EBGaramond08-Regular.otf] Error 1</pre>
