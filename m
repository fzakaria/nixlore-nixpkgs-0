From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.1.20
Date: Mon, 26 Jan 2026 07:31:13 +0000
Message-ID: <482651.c3798226248@nixpkgs.nixlore.dev>
In-Reply-To: <482651@nixpkgs.nixlore.dev>
References: <482651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482651#issuecomment-3798226248
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482651`
Commit: [`a79eb63d30bbcda5244b2f81254ab80947b66bb6`](https://github.com/NixOS/nixpkgs/commit/a79eb63d30bbcda5244b2f81254ab80947b66bb6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a79eb63d30bbcda5244b2f81254ab80947b66bb6..pull/482651/head))
Merge: [`0c672b3adece72804dd4fca476b9c7fba3d7b372`](https://github.com/NixOS/nixpkgs/commit/0c672b3adece72804dd4fca476b9c7fba3d7b372)

Logs: https://github.com/markus1189/nixpkgs-review-gha/actions/runs/21349544971

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- claude-code-bin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- claude-code-bin

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- claude-code-bin

---

Error logs: `x86_64-darwin`

claude-code-bin
<pre>  https://github.com/oven-sh/bun/releases/download/bun-v1.3.5/bun-darwin-x64-baseline.zip
546 | Error generating stack: `+m.message+`
547 | `+m.stack}}function fH(Q,N){if(typeof Q===&quot;object&quot;&amp;&amp;Q!==null){var R=qKH.get(Q);if(R!==void 0)return R;return N={value:Q,source:N,stack:DH(N)},qKH.set(Q,N),N}return{value:Q,source:N,stack:DH(N)}}function WH(Q,N){Rd[Hb++]=kO,Rd[Hb++]=de,de=Q,kO=N}function QH(Q,N,R){IW[pV++]=lV,IW[pV++]=wZ,IW[pV++]=gO,gO=Q;var m=lV;Q=wZ;var r=32-HW(m)-1;m&amp;=~(1&lt;&lt;r),R+=1;var HH=32-HW(N)+r;if(30&lt;HH){var vH=r-r%5;HH=(m&amp;(1&lt;&lt;vH)-1).toString(32),m&gt;&gt;=vH,r-=vH,lV=1&lt;&lt;32-HW(N)+r|R&lt;&lt;r|m,wZ=HH+Q}else lV=1&lt;&lt;HH|R&lt;&lt;r|m,wZ=Q}function OH(Q){Q.return!==null&amp;&amp;(WH(Q,1),QH(Q,1,0))}function zH(Q){for(;Q===de;)de=Rd[--Hb],Rd[Hb]=null,kO=Rd[--Hb],Rd[Hb]=null;for(;Q===gO;)gO=IW[--pV],IW[pV]=null,wZ=IW[--pV],IW[pV]=null,lV=IW[--pV],IW[pV]=null}function AH(Q,N){IW[pV++]=lV,IW[pV++]=wZ,IW[pV++]=gO,lV=N.id,wZ=N.overflow,gO=Q}function JH(Q,N){X(Ab,N),X(PZ,Q),X(N8,null),Q=yfH(N),_(N8),X(N8,Q)}function TH(){_(N8),_(PZ),_(Ab)}function PH(Q){Q.memoizedState!==null&amp;&amp;X(pe,Q);var N=N8.current,R=Pj(N,Q.type);N!==R&amp;&amp;(X(PZ,Q),X(N8,R))}function iH(Q){PZ.current===Q&amp;&amp;(_(
548 |   `+(m.join(&quot; &gt; &quot;)+`
549 |
550 | No matching component was found for:
551 | `+FA.replace(/^Error(:[^\n]*)?\n/,&quot;&quot;))});return MA.prototype=Object.create(jH.prototype),MA.prototype.constructor=MA,MA.prototype.toString=function(){return this.message===void 0?this.name:this.name+&quot;: &quot;+this.message},MA}var dH=void 0;function e(xH){throw new dH(xH)}var t=(xH)=&gt;{return xH||e(&quot;Cannot use deleted val. handle = &quot;+xH),TH[xH].value},MH=(xH)=&gt;{switch(xH){case void 0:return 1;case null:return 2;case!0:return 3;case!1:return 4;default:var jH=PH.length?PH.pop():TH.length;return TH[jH]={ga:1,value:xH},jH}},EH=void 0,CH=void 0;function GH(xH){for(var jH=&quot;&quot;;J[xH];)jH+=CH[J[xH++]];return jH}var LH=[];function UH(){for(;LH.length;){var xH=LH.pop();xH.M.$=!1,xH.delete()}}var wH=void 0,rH={};function uH(xH,jH){for(jH===void 0&amp;&amp;e(&quot;ptr should not be undefined&quot;);xH.R;)jH=xH.ba(jH),xH=xH.R;return jH}var eH={};function DA(xH){xH=T5(xH);var jH=GH(xH);return L0(xH),jH}function _A(xH,jH){var MA=eH[xH];return MA===void 0&amp;&amp;e(jH+&quot; has unknown type &quot;+DA(xH)),MA}function jA(){}var LL=!1;function FL(xH){--xH.count.value,x

TypeError: failed to initialize Segmenter
      at &lt;anonymous&gt; (/$bunfs/root/claude:551:48952)
      at &lt;anonymous&gt; (/$bunfs/root/claude:11:1011)
      at &lt;anonymous&gt; (/$bunfs/root/claude:552:50)
      at &lt;anonymous&gt; (/$bunfs/root/claude:11:1011)
      at &lt;anonymous&gt; (/$bunfs/root/claude:554:263)
      at &lt;anonymous&gt; (/$bunfs/root/claude:11:1011)
      at &lt;anonymous&gt; (/$bunfs/root/claude:563:400)
      at &lt;anonymous&gt; (/$bunfs/root/claude:11:1011)
      at &lt;anonymous&gt; (/$bunfs/root/claude:563:5575)

Bun v1.3.5 (macOS x64)</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- claude-code-bin

---

Error logs: `aarch64-darwin`

claude-code-bin
<pre>Did not find version 2.1.19 in the output of the command /nix/store/pnqb45ld7q7hn6714f1k78ixrgnqhx6z-claude-code-bin-2.1.19/bin/claude --version
546 | Error generating stack: `+c.message+`
547 | `+c.stack}}function $T(L,N){if(typeof L===&quot;object&quot;&amp;&amp;L!==null){var S=PET.get(L);if(S!==void 0)return S;return N={value:L,source:N,stack:CT(N)},PET.set(L,N),N}return{value:L,source:N,stack:CT(N)}}function IT(L,N){Sd[Ty++]=vz,Sd[Ty++]=de,de=L,vz=N}function LT(L,N,S){AI[dh++]=ph,AI[dh++]=VK,AI[dh++]=gz,gz=L;var c=ph;L=VK;var a=32-eX(c)-1;c&amp;=~(1&lt;&lt;a),S+=1;var TT=32-eX(N)+a;if(30&lt;TT){var vT=a-a%5;TT=(c&amp;(1&lt;&lt;vT)-1).toString(32),c&gt;&gt;=vT,a-=vT,ph=1&lt;&lt;32-eX(N)+a|S&lt;&lt;a|c,VK=TT+L}else ph=1&lt;&lt;TT|S&lt;&lt;a|c,VK=L}function zT(L){L.return!==null&amp;&amp;(IT(L,1),LT(L,1,0))}function fT(L){for(;L===de;)de=Sd[--Ty],Sd[Ty]=null,vz=Sd[--Ty],Sd[Ty]=null;for(;L===gz;)gz=AI[--dh],AI[dh]=null,VK=AI[--dh],AI[dh]=null,ph=AI[--dh],AI[dh]=null}function RT(L,N){AI[dh++]=ph,AI[dh++]=VK,AI[dh++]=gz,ph=N.id,VK=N.overflow,gz=L}function QT(L,N){O(Ry,N),O(UK,L),O(K4,null),L=j1T(N),J(K4),O(K4,L)}function VT(){J(K4),J(UK),J(Ry)}function FT(L){L.memoizedState!==null&amp;&amp;O(pe,L);var N=K4.current,S=Fx(N,L.type);N!==S&amp;&amp;(O(UK,L),O(K4,S))}function iT(L){UK.current===L&amp;&amp;(J(
548 |   `+(c.join(&quot; &gt; &quot;)+`
549 |
550 | No matching component was found for:
551 | `+ZR.replace(/^Error(:[^\n]*)?\n/,&quot;&quot;))});return HR.prototype=Object.create(xT.prototype),HR.prototype.constructor=HR,HR.prototype.toString=function(){return this.message===void 0?this.name:this.name+&quot;: &quot;+this.message},HR}var dT=void 0;function e(kT){throw new dT(kT)}var t=(kT)=&gt;{return kT||e(&quot;Cannot use deleted val. handle = &quot;+kT),VT[kT].value},HT=(kT)=&gt;{switch(kT){case void 0:return 1;case null:return 2;case!0:return 3;case!1:return 4;default:var xT=FT.length?FT.pop():VT.length;return VT[xT]={ga:1,value:kT},xT}},BT=void 0,XT=void 0;function GT(kT){for(var xT=&quot;&quot;;Q[kT];)xT+=XT[Q[kT++]];return xT}var AT=[];function qT(){for(;AT.length;){var kT=AT.pop();kT.M.$=!1,kT.delete()}}var UT=void 0,aT={};function wT(kT,xT){for(xT===void 0&amp;&amp;e(&quot;ptr should not be undefined&quot;);kT.R;)xT=kT.ba(xT),kT=kT.R;return xT}var eT={};function CR(kT){kT=Yq(kT);var xT=GT(kT);return A7(kT),xT}function JR(kT,xT){var HR=eT[kT];return HR===void 0&amp;&amp;e(xT+&quot; has unknown type &quot;+CR(kT)),HR}function xR(){}var AA=!1;function ZA(kT){--kT.count.value,k

TypeError: failed to initialize Segmenter
      at &lt;anonymous&gt; (/$bunfs/root/claude:551:48952)
      at &lt;anonymous&gt; (/$bunfs/root/claude:11:1011)
      at &lt;anonymous&gt; (/$bunfs/root/claude:552:50)
      at &lt;anonymous&gt; (/$bunfs/root/claude:11:1011)
      at &lt;anonymous&gt; (/$bunfs/root/claude:554:263)
      at &lt;anonymous&gt; (/$bunfs/root/claude:11:1011)
      at &lt;anonymous&gt; (/$bunfs/root/claude:563:400)
      at &lt;anonymous&gt; (/$bunfs/root/claude:11:1011)
      at &lt;anonymous&gt; (/$bunfs/root/claude:563:5575)

Bun v1.3.5 (macOS arm64)</pre>
