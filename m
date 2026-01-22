From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: use native distribution
Date: Thu, 22 Jan 2026 08:14:53 +0000
Message-ID: <482591.c3783100774@nixpkgs.nixlore.dev>
In-Reply-To: <482591@nixpkgs.nixlore.dev>
References: <482591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482591#issuecomment-3783100774
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482591`
Commit: [`0a972667f2d50be0b81fce93cf233459b5f29530`](https://github.com/NixOS/nixpkgs/commit/0a972667f2d50be0b81fce93cf233459b5f29530) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0a972667f2d50be0b81fce93cf233459b5f29530..pull/482591/head))
Merge: [`f861048d8b34ae0ffb329b7cc082beb5220c18fd`](https://github.com/NixOS/nixpkgs/commit/f861048d8b34ae0ffb329b7cc082beb5220c18fd)

Logs: https://github.com/markus1189/nixpkgs-review-gha/actions/runs/21240795208

---
### `x86_64-linux`

  :x: 1 package failed to build:

- vscode-extensions.anthropic.claude-code

  :white_check_mark: 1 package built:

- claude-code

---
### `aarch64-linux`

  :x: 1 package failed to build:

- vscode-extensions.anthropic.claude-code

  :white_check_mark: 1 package built:

- claude-code

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- claude-code
- vscode-extensions.anthropic.claude-code

---

Error logs: `x86_64-darwin`

claude-code
<pre>  https://github.com/oven-sh/bun/releases/download/bun-v1.3.5/bun-darwin-x64-baseline.zip
525 | Error generating stack: `+g.message+`
526 | `+g.stack}}function WH(Q,Z){if(typeof Q===&quot;object&quot;&amp;&amp;Q!==null){var b=PVH.get(Q);if(b!==void 0)return b;return Z={value:Q,source:Z,stack:$H(Z)},PVH.set(Q,Z),Z}return{value:Q,source:Z,stack:$H(Z)}}function uH(Q,Z){dm[zq++]=KP,dm[zq++]=qt,qt=Q,KP=Z}function qH(Q,Z,b){I6[pW++]=lW,I6[pW++]=ZQ,I6[pW++]=QP,QP=Q;var g=lW;Q=ZQ;var n=32-H6(g)-1;g&amp;=~(1&lt;&lt;n),b+=1;var IH=32-H6(Z)+n;if(30&lt;IH){var yH=n-n%5;IH=(g&amp;(1&lt;&lt;yH)-1).toString(32),g&gt;&gt;=yH,n-=yH,lW=1&lt;&lt;32-H6(Z)+n|b&lt;&lt;n|g,ZQ=IH+Q}else lW=1&lt;&lt;IH|b&lt;&lt;n|g,ZQ=Q}function RH(Q){Q.return!==null&amp;&amp;(uH(Q,1),qH(Q,1,0))}function NH(Q){for(;Q===qt;)qt=dm[--zq],dm[zq]=null,KP=dm[--zq],dm[zq]=null;for(;Q===QP;)QP=I6[--pW],I6[pW]=null,ZQ=I6[--pW],I6[pW]=null,lW=I6[--pW],I6[pW]=null}function LH(Q,Z){I6[pW++]=lW,I6[pW++]=ZQ,I6[pW++]=QP,lW=Z.id,ZQ=Z.overflow,QP=Q}function BH(Q,Z){X(qq,Z),X(NQ,Q),X(kU,null),Q=X0H(Z),_(kU),X(kU,Q)}function QH(){_(kU),_(NQ),_(qq)}function TH(Q){Q.memoizedState!==null&amp;&amp;X(St,Q);var Z=kU.current,b=ch(Z,Q.type);Z!==b&amp;&amp;(X(NQ,Q),X(kU,b))}function cH(Q){NQ.current===Q&amp;&amp;(_(
527 |   `+(g.join(&quot; &gt; &quot;)+`
528 |
529 | No matching component was found for:
530 | `+WA.replace(/^Error(:[^\n]*)?\n/,&quot;&quot;))});return IA.prototype=Object.create(hH.prototype),IA.prototype.constructor=IA,IA.prototype.toString=function(){return this.message===void 0?this.name:this.name+&quot;: &quot;+this.message},IA}var OH=void 0;function EH(zH){throw new OH(zH)}var l=(zH)=&gt;{return zH||EH(&quot;Cannot use deleted val. handle = &quot;+zH),QH[zH].value},HH=(zH)=&gt;{switch(zH){case void 0:return 1;case null:return 2;case!0:return 3;case!1:return 4;default:var hH=TH.length?TH.pop():QH.length;return QH[hH]={ga:1,value:zH},hH}},MH=void 0,t=void 0;function GH(zH){for(var hH=&quot;&quot;;J[zH];)hH+=t[J[zH++]];return hH}var JH=[];function ZH(){for(;JH.length;){var zH=JH.pop();zH.M.$=!1,zH.delete()}}var xH=void 0,lH={};function dH(zH,hH){for(hH===void 0&amp;&amp;EH(&quot;ptr should not be undefined&quot;);zH.R;)hH=zH.ba(hH),zH=zH.R;return hH}var LA={};function JA(zH){zH=H2(zH);var hH=GH(zH);return c9(zH),hH}function MA(zH,hH){var IA=LA[zH];return IA===void 0&amp;&amp;EH(hH+&quot; has unknown type &quot;+JA(zH)),IA}function LL(){}var UI=!1;function yL(zH){--zH.count.value

TypeError: failed to initialize Segmenter
      at &lt;anonymous&gt; (/$bunfs/root/claude:530:48716)
      at &lt;anonymous&gt; (/$bunfs/root/claude:11:1004)
      at &lt;anonymous&gt; (/$bunfs/root/claude:531:50)
      at &lt;anonymous&gt; (/$bunfs/root/claude:11:1004)
      at &lt;anonymous&gt; (/$bunfs/root/claude:533:263)
      at &lt;anonymous&gt; (/$bunfs/root/claude:11:1004)
      at &lt;anonymous&gt; (/$bunfs/root/claude:542:400)
      at &lt;anonymous&gt; (/$bunfs/root/claude:11:1004)
      at &lt;anonymous&gt; (/$bunfs/root/claude:542:5569)

Bun v1.3.5 (macOS x64)</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- claude-code
- vscode-extensions.anthropic.claude-code

---

Error logs: `aarch64-darwin`

claude-code
<pre>Did not find version 2.1.14 in the output of the command /nix/store/vp7pzg1l6qm81bzq40nj4f98ipj5i65c-claude-code-2.1.14/bin/claude --version
525 | Error generating stack: `+u.message+`
526 | `+u.stack}}function XT(L,K){if(typeof L===&quot;object&quot;&amp;&amp;L!==null){var y=zhT.get(L);if(y!==void 0)return y;return K={value:L,source:K,stack:DT(K)},zhT.set(L,K),K}return{value:L,source:K,stack:DT(K)}}function zT(L,K){dm[wb++]=ZV,dm[wb++]=Ps,Ps=L,ZV=K}function bT(L,K,y){AI[dX++]=pX,AI[dX++]=LL,AI[dX++]=EV,EV=L;var u=pX;L=LL;var n=32-eO(u)-1;u&amp;=~(1&lt;&lt;n),y+=1;var _T=32-eO(K)+n;if(30&lt;_T){var jT=n-n%5;_T=(u&amp;(1&lt;&lt;jT)-1).toString(32),u&gt;&gt;=jT,n-=jT,pX=1&lt;&lt;32-eO(K)+n|y&lt;&lt;n|u,LL=_T+L}else pX=1&lt;&lt;_T|y&lt;&lt;n|u,LL=L}function ST(L){L.return!==null&amp;&amp;(zT(L,1),bT(L,1,0))}function NT(L){for(;L===Ps;)Ps=dm[--wb],dm[wb]=null,ZV=dm[--wb],dm[wb]=null;for(;L===EV;)EV=AI[--dX],AI[dX]=null,LL=AI[--dX],AI[dX]=null,pX=AI[--dX],AI[dX]=null}function AT(L,K){AI[dX++]=pX,AI[dX++]=LL,AI[dX++]=EV,pX=K.id,LL=K.overflow,EV=L}function WT(L,K){O(bb,K),O(KL,L),O(v$,null),L=O7T(K),J(v$),O(v$,L)}function LT(){J(v$),J(KL),J(bb)}function YT(L){L.memoizedState!==null&amp;&amp;O(ys,L);var K=v$.current,y=cM(K,L.type);K!==y&amp;&amp;(O(KL,L),O(v$,y))}function cT(L){KL.current===L&amp;&amp;(J(
527 |   `+(u.join(&quot; &gt; &quot;)+`
528 |
529 | No matching component was found for:
530 | `+XR.replace(/^Error(:[^\n]*)?\n/,&quot;&quot;))});return _R.prototype=Object.create(MT.prototype),_R.prototype.constructor=_R,_R.prototype.toString=function(){return this.message===void 0?this.name:this.name+&quot;: &quot;+this.message},_R}var fT=void 0;function BT(wT){throw new fT(wT)}var l=(wT)=&gt;{return wT||BT(&quot;Cannot use deleted val. handle = &quot;+wT),LT[wT].value},TT=(wT)=&gt;{switch(wT){case void 0:return 1;case null:return 2;case!0:return 3;case!1:return 4;default:var MT=YT.length?YT.pop():LT.length;return LT[MT]={ga:1,value:wT},MT}},HT=void 0,s=void 0;function GT(wT){for(var MT=&quot;&quot;;Q[wT];)MT+=s[Q[wT++]];return MT}var QT=[];function KT(){for(;QT.length;){var wT=QT.pop();wT.M.$=!1,wT.delete()}}var kT=void 0,lT={};function dT(wT,MT){for(MT===void 0&amp;&amp;BT(&quot;ptr should not be undefined&quot;);wT.R;)MT=wT.ba(MT),wT=wT.R;return MT}var AR={};function QR(wT){wT=eW(wT);var MT=GT(wT);return c8(wT),MT}function HR(wT,MT){var _R=AR[wT];return _R===void 0&amp;&amp;BT(MT+&quot; has unknown type &quot;+QR(wT)),_R}function AA(){}var q9=!1;function jA(wT){--wT.count.value

TypeError: failed to initialize Segmenter
      at &lt;anonymous&gt; (/$bunfs/root/claude:530:48716)
      at &lt;anonymous&gt; (/$bunfs/root/claude:11:1004)
      at &lt;anonymous&gt; (/$bunfs/root/claude:531:50)
      at &lt;anonymous&gt; (/$bunfs/root/claude:11:1004)
      at &lt;anonymous&gt; (/$bunfs/root/claude:533:263)
      at &lt;anonymous&gt; (/$bunfs/root/claude:11:1004)
      at &lt;anonymous&gt; (/$bunfs/root/claude:542:400)
      at &lt;anonymous&gt; (/$bunfs/root/claude:11:1004)
      at &lt;anonymous&gt; (/$bunfs/root/claude:542:5569)

Bun v1.3.5 (macOS arm64)</pre>
