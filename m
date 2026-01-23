From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.1.20
Date: Fri, 23 Jan 2026 09:21:28 +0000
Message-ID: <482651.c3789246486@nixpkgs.nixlore.dev>
In-Reply-To: <482651@nixpkgs.nixlore.dev>
References: <482651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482651#issuecomment-3789246486
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482651`
Commit: [`d21c471a8436bf391ee1eb6800832859231a1062`](https://github.com/NixOS/nixpkgs/commit/d21c471a8436bf391ee1eb6800832859231a1062) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d21c471a8436bf391ee1eb6800832859231a1062..pull/482651/head))
Merge: [`c13a52025f93fc3b017c3a24682ccff5d24a9050`](https://github.com/NixOS/nixpkgs/commit/c13a52025f93fc3b017c3a24682ccff5d24a9050)

Logs: https://github.com/markus1189/nixpkgs-review-gha/actions/runs/21280929972

---
### `x86_64-linux`

  :x: 1 package failed to build:

- claude-code-bin

---

Error logs: `x86_64-linux`

claude-code-bin
<pre>stripping (with command strip and flags -S -p) in  /nix/store/kl2jlircsa15zdjsass68fyvilgfizp0-claude-code-bin-2.1.15/bin
automatically fixing dependencies for ELF files
{&#x27;add_existing&#x27;: True,
 &#x27;append_rpaths&#x27;: [],
 &#x27;extra_args&#x27;: [],
 &#x27;ignore_missing&#x27;: [],
 &#x27;keep_libc&#x27;: False,
 &#x27;libs&#x27;: [],
 &#x27;paths&#x27;: [PosixPath(&#x27;/nix/store/kl2jlircsa15zdjsass68fyvilgfizp0-claude-code-bin-2.1.15&#x27;)],
 &#x27;preserve_origin&#x27;: False,
 &#x27;recursive&#x27;: True,
 &#x27;runtime_dependencies&#x27;: []}
setting interpreter of /nix/store/kl2jlircsa15zdjsass68fyvilgfizp0-claude-code-bin-2.1.15/bin/.claude-wrapped
searching for dependencies of /nix/store/kl2jlircsa15zdjsass68fyvilgfizp0-claude-code-bin-2.1.15/bin/.claude-wrapped
auto-patchelf: 0 dependencies could not be satisfied
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 2.1.15 in the output of the command /nix/store/kl2jlircsa15zdjsass68fyvilgfizp0-claude-code-bin-2.1.15/bin/claude --version
1.3.6</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- claude-code-bin

---

Error logs: `aarch64-linux`

claude-code-bin
<pre>stripping (with command strip and flags -S -p) in  /nix/store/3pgq4v9qjr3mk175061p2pm10nxssni5-claude-code-bin-2.1.15/bin
automatically fixing dependencies for ELF files
{&#x27;add_existing&#x27;: True,
 &#x27;append_rpaths&#x27;: [],
 &#x27;extra_args&#x27;: [],
 &#x27;ignore_missing&#x27;: [],
 &#x27;keep_libc&#x27;: False,
 &#x27;libs&#x27;: [],
 &#x27;paths&#x27;: [PosixPath(&#x27;/nix/store/3pgq4v9qjr3mk175061p2pm10nxssni5-claude-code-bin-2.1.15&#x27;)],
 &#x27;preserve_origin&#x27;: False,
 &#x27;recursive&#x27;: True,
 &#x27;runtime_dependencies&#x27;: []}
setting interpreter of /nix/store/3pgq4v9qjr3mk175061p2pm10nxssni5-claude-code-bin-2.1.15/bin/.claude-wrapped
searching for dependencies of /nix/store/3pgq4v9qjr3mk175061p2pm10nxssni5-claude-code-bin-2.1.15/bin/.claude-wrapped
auto-patchelf: 0 dependencies could not be satisfied
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 2.1.15 in the output of the command /nix/store/3pgq4v9qjr3mk175061p2pm10nxssni5-claude-code-bin-2.1.15/bin/claude --version
1.3.6</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- claude-code-bin

---

Error logs: `x86_64-darwin`

claude-code-bin
<pre>Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-8401-1936405022/ in /nix/store/32gpjmkkqs57jdp7dd8xkfn4jhc5clhw-claude-code-bin-2.1.15...
patching script interpreter paths in /nix/store/32gpjmkkqs57jdp7dd8xkfn4jhc5clhw-claude-code-bin-2.1.15
signing /nix/store/32gpjmkkqs57jdp7dd8xkfn4jhc5clhw-claude-code-bin-2.1.15
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 2.1.15 in the output of the command /nix/store/32gpjmkkqs57jdp7dd8xkfn4jhc5clhw-claude-code-bin-2.1.15/bin/claude --version
warn: CPU lacks AVX support, strange crashes may occur. Reinstall Bun or use *-baseline build:
  https://github.com/oven-sh/bun/releases/download/bun-v1.3.6/bun-darwin-x64-baseline.zip
error: Invalid DNS result order.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- claude-code-bin

---

Error logs: `aarch64-darwin`

claude-code-bin
<pre>Did not find version 2.1.15 in the output of the command /nix/store/vd48vjc722gz660cfyrzbd42y0xhyzyn-claude-code-bin-2.1.15/bin/claude --version
525 | Error generating stack: `+u.message+`
526 | `+u.stack}}function ET(L,K){if(typeof L===&quot;object&quot;&amp;&amp;L!==null){var k=MhT.get(L);if(k!==void 0)return k;return K={value:L,source:K,stack:DT(K)},MhT.set(L,K),K}return{value:L,source:K,stack:DT(K)}}function hT(L,K){Rc[jb++]=UU,Rc[jb++]=xs,xs=L,UU=K}function FT(L,K,k){DI[Rh++]=Ah,DI[Rh++]=fL,DI[Rh++]=zU,zU=L;var u=Ah;L=fL;var n=32-AI(u)-1;u&amp;=~(1&lt;&lt;n),k+=1;var _T=32-AI(K)+n;if(30&lt;_T){var jT=n-n%5;_T=(u&amp;(1&lt;&lt;jT)-1).toString(32),u&gt;&gt;=jT,n-=jT,Ah=1&lt;&lt;32-AI(K)+n|k&lt;&lt;n|u,fL=_T+L}else Ah=1&lt;&lt;_T|k&lt;&lt;n|u,fL=L}function fT(L){L.return!==null&amp;&amp;(hT(L,1),FT(L,1,0))}function YT(L){for(;L===xs;)xs=Rc[--jb],Rc[jb]=null,UU=Rc[--jb],Rc[jb]=null;for(;L===zU;)zU=DI[--Rh],DI[Rh]=null,fL=DI[--Rh],DI[Rh]=null,Ah=DI[--Rh],DI[Rh]=null}function TT(L,K){DI[Rh++]=Ah,DI[Rh++]=fL,DI[Rh++]=zU,Ah=K.id,fL=K.overflow,zU=L}function $T(L,K){O(xb,K),O(wL,L),O(i$,null),L=Z7T(K),J(i$),O(i$,L)}function XT(){J(i$),J(wL),J(xb)}function xT(L){L.memoizedState!==null&amp;&amp;O(vs,L);var K=i$.current,k=eM(K,L.type);K!==k&amp;&amp;(O(wL,L),O(i$,k))}function PT(L){wL.current===L&amp;&amp;(J(
527 |   `+(u.join(&quot; &gt; &quot;)+`
528 |
529 | No matching component was found for:
530 | `+hR.replace(/^Error(:[^\n]*)?\n/,&quot;&quot;))});return _R.prototype=Object.create(MT.prototype),_R.prototype.constructor=_R,_R.prototype.toString=function(){return this.message===void 0?this.name:this.name+&quot;: &quot;+this.message},_R}var kT=void 0;function e(wT){throw new kT(wT)}var p=(wT)=&gt;{return wT||e(&quot;Cannot use deleted val. handle = &quot;+wT),XT[wT].value},AT=(wT)=&gt;{switch(wT){case void 0:return 1;case null:return 2;case!0:return 3;case!1:return 4;default:var MT=xT.length?xT.pop():XT.length;return XT[MT]={ga:1,value:wT},MT}},BT=void 0,t=void 0;function WT(wT){for(var MT=&quot;&quot;;Q[wT];)MT+=t[Q[wT++]];return MT}var QT=[];function NT(){for(;QT.length;){var wT=QT.pop();wT.M.$=!1,wT.delete()}}var ST=void 0,aT={};function dT(wT,MT){for(MT===void 0&amp;&amp;e(&quot;ptr should not be undefined&quot;);wT.R;)MT=wT.ba(MT),wT=wT.R;return MT}var HR={};function NR(wT){wT=XH(wT);var MT=WT(wT);return A8(wT),MT}function JR(wT,MT){var _R=HR[wT];return _R===void 0&amp;&amp;e(MT+&quot; has unknown type &quot;+NR(wT)),_R}function oR(){}var $9=!1;function R9(wT){--wT.count.value,wT.

TypeError: failed to initialize Segmenter
      at &lt;anonymous&gt; (/$bunfs/root/claude:530:48679)
      at &lt;anonymous&gt; (/$bunfs/root/claude:11:1004)
      at &lt;anonymous&gt; (/$bunfs/root/claude:531:50)
      at &lt;anonymous&gt; (/$bunfs/root/claude:11:1004)
      at &lt;anonymous&gt; (/$bunfs/root/claude:533:263)
      at &lt;anonymous&gt; (/$bunfs/root/claude:11:1004)
      at &lt;anonymous&gt; (/$bunfs/root/claude:542:400)
      at &lt;anonymous&gt; (/$bunfs/root/claude:11:1004)
      at &lt;anonymous&gt; (/$bunfs/root/claude:542:5575)

Bun v1.3.6 (macOS arm64)</pre>
