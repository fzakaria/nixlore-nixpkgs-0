From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skalibs: 2.14.5.1 -> 2.15.0.0
Date: Wed, 20 May 2026 00:19:00 +0000
Message-ID: <520415.c4493329820@nixpkgs.nixlore.dev>
In-Reply-To: <520415@nixpkgs.nixlore.dev>
References: <520415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520415#issuecomment-4493329820
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 520415`
Commit: `04774d3a977fefcb9b42028e1ee7583b9a11c59b`

---
### `x86_64-linux`

  :x: 32 packages failed to build:

- execline (skawarePackages.execline)
- execline.bin (skawarePackages.execline.bin)
- execline.dev (skawarePackages.execline.dev)
- execline.doc (skawarePackages.execline.doc)
- execline.lib (skawarePackages.execline.lib)
- execline.man (skawarePackages.execline.man)
- s6 (skawarePackages.s6)
- s6-linux-init (skawarePackages.s6-linux-init)
- s6-linux-init.bin (skawarePackages.s6-linux-init.bin)
- s6-linux-init.dev (skawarePackages.s6-linux-init.dev)
- s6-linux-init.doc (skawarePackages.s6-linux-init.doc)
- s6-linux-utils (skawarePackages.s6-linux-utils)
- s6-linux-utils.bin (skawarePackages.s6-linux-utils.bin)
- s6-linux-utils.dev (skawarePackages.s6-linux-utils.dev)
- s6-linux-utils.doc (skawarePackages.s6-linux-utils.doc)
- s6-networking (skawarePackages.s6-networking)
- s6-networking.bin (skawarePackages.s6-networking.bin)
- s6-networking.dev (skawarePackages.s6-networking.dev)
- s6-networking.doc (skawarePackages.s6-networking.doc)
- s6-networking.lib (skawarePackages.s6-networking.lib)
- s6-networking.man (skawarePackages.s6-networking.man)
- s6-rc (skawarePackages.s6-rc)
- s6-rc.dev (skawarePackages.s6-rc.dev)
- s6-rc.doc (skawarePackages.s6-rc.doc)
- s6-rc.man (skawarePackages.s6-rc.man)
- s6.dev (skawarePackages.s6.dev)
- s6.doc (skawarePackages.s6.doc)
- s6.man (skawarePackages.s6.man)
- sdnotify-wrapper (skawarePackages.sdnotify-wrapper)
- sdnotify-wrapper.bin (skawarePackages.sdnotify-wrapper.bin)
- sdnotify-wrapper.doc (skawarePackages.sdnotify-wrapper.doc)
- sequoia-chameleon-gnupg

  :white_check_mark: 39 packages built:

- fdtools
- fdtools.bin
- fdtools.dev
- fdtools.doc
- fdtools.lib
- fdtools.man
- mdevd (skawarePackages.mdevd)
- mdevd.bin (skawarePackages.mdevd.bin)
- mdevd.dev (skawarePackages.mdevd.dev)
- mdevd.doc (skawarePackages.mdevd.doc)
- nsss (skawarePackages.nsss)
- nsss.bin (skawarePackages.nsss.bin)
- nsss.dev (skawarePackages.nsss.dev)
- nsss.doc (skawarePackages.nsss.doc)
- nsss.lib (skawarePackages.nsss.lib)
- s6-dns (skawarePackages.s6-dns)
- s6-dns.bin (skawarePackages.s6-dns.bin)
- s6-dns.dev (skawarePackages.s6-dns.dev)
- s6-dns.doc (skawarePackages.s6-dns.doc)
- s6-dns.lib (skawarePackages.s6-dns.lib)
- s6-portable-utils (skawarePackages.s6-portable-utils)
- s6-portable-utils.bin (skawarePackages.s6-portable-utils.bin)
- s6-portable-utils.dev (skawarePackages.s6-portable-utils.dev)
- s6-portable-utils.doc (skawarePackages.s6-portable-utils.doc)
- s6-portable-utils.man (skawarePackages.s6-portable-utils.man)
- skalibs (skawarePackages.skalibs)
- skalibs.dev (skawarePackages.skalibs.dev)
- skalibs.doc (skawarePackages.skalibs.doc)
- skalibs.lib (skawarePackages.skalibs.lib)
- tipidee (skawarePackages.tipidee)
- tipidee.bin (skawarePackages.tipidee.bin)
- tipidee.dev (skawarePackages.tipidee.dev)
- tipidee.doc (skawarePackages.tipidee.doc)
- tipidee.lib (skawarePackages.tipidee.lib)
- utmps (skawarePackages.utmps)
- utmps.bin (skawarePackages.utmps.bin)
- utmps.dev (skawarePackages.utmps.dev)
- utmps.doc (skawarePackages.utmps.doc)
- utmps.lib (skawarePackages.utmps.lib)

---

Error logs: `x86_64-linux`

execline
<pre>&#x27;/nix/store/c2hixvx0njm9rmwyg2fbzcwj6cgaqp4a-execline-man-pages-2.9.8.1.3/share/man/man1/runblock.1.gz&#x27; -&gt; &#x27;/nix/store/3zqnfpfk8ifc3a3k1hyhrgdyjjbv9mw7-execline-2.9.8.1-man/share/man/man1/runblock.1.gz&#x27;
&#x27;/nix/store/c2hixvx0njm9rmwyg2fbzcwj6cgaqp4a-execline-man-pages-2.9.8.1.3/share/man/man1/shift.1.gz&#x27; -&gt; &#x27;/nix/store/3zqnfpfk8ifc3a3k1hyhrgdyjjbv9mw7-execline-2.9.8.1-man/share/man/man1/shift.1.gz&#x27;
&#x27;/nix/store/c2hixvx0njm9rmwyg2fbzcwj6cgaqp4a-execline-man-pages-2.9.8.1.3/share/man/man1/trap.1.gz&#x27; -&gt; &#x27;/nix/store/3zqnfpfk8ifc3a3k1hyhrgdyjjbv9mw7-execline-2.9.8.1-man/share/man/man1/trap.1.gz&#x27;
&#x27;/nix/store/c2hixvx0njm9rmwyg2fbzcwj6cgaqp4a-execline-man-pages-2.9.8.1.3/share/man/man1/tryexec.1.gz&#x27; -&gt; &#x27;/nix/store/3zqnfpfk8ifc3a3k1hyhrgdyjjbv9mw7-execline-2.9.8.1-man/share/man/man1/tryexec.1.gz&#x27;
&#x27;/nix/store/c2hixvx0njm9rmwyg2fbzcwj6cgaqp4a-execline-man-pages-2.9.8.1.3/share/man/man1/unexport.1.gz&#x27; -&gt; &#x27;/nix/store/3zqnfpfk8ifc3a3k1hyhrgdyjjbv9mw7-execline-2.9.8.1-man/share/man/man1/unexport.1.gz&#x27;
&#x27;/nix/store/c2hixvx0njm9rmwyg2fbzcwj6cgaqp4a-execline-man-pages-2.9.8.1.3/share/man/man1/wait.1.gz&#x27; -&gt; &#x27;/nix/store/3zqnfpfk8ifc3a3k1hyhrgdyjjbv9mw7-execline-2.9.8.1-man/share/man/man1/wait.1.gz&#x27;
&#x27;/nix/store/c2hixvx0njm9rmwyg2fbzcwj6cgaqp4a-execline-man-pages-2.9.8.1.3/share/man/man1/withstdinas.1.gz&#x27; -&gt; &#x27;/nix/store/3zqnfpfk8ifc3a3k1hyhrgdyjjbv9mw7-execline-2.9.8.1-man/share/man/man1/withstdinas.1.gz&#x27;
&#x27;/nix/store/c2hixvx0njm9rmwyg2fbzcwj6cgaqp4a-execline-man-pages-2.9.8.1.3/share/man/man7&#x27; -&gt; &#x27;/nix/store/3zqnfpfk8ifc3a3k1hyhrgdyjjbv9mw7-execline-2.9.8.1-man/share/man/man7&#x27;
&#x27;/nix/store/c2hixvx0njm9rmwyg2fbzcwj6cgaqp4a-execline-man-pages-2.9.8.1.3/share/man/man7/execline-block.7.gz&#x27; -&gt; &#x27;/nix/store/3zqnfpfk8ifc3a3k1hyhrgdyjjbv9mw7-execline-2.9.8.1-man/share/man/man7/execline-block.7.gz&#x27;
&#x27;/nix/store/c2hixvx0njm9rmwyg2fbzcwj6cgaqp4a-execline-man-pages-2.9.8.1.3/share/man/man7/execline-components.7.gz&#x27; -&gt; &#x27;/nix/store/3zqnfpfk8ifc3a3k1hyhrgdyjjbv9mw7-execline-2.9.8.1-man/share/man/man7/execline-components.7.gz&#x27;
&#x27;/nix/store/c2hixvx0njm9rmwyg2fbzcwj6cgaqp4a-execline-man-pages-2.9.8.1.3/share/man/man7/execline-exitcodes.7.gz&#x27; -&gt; &#x27;/nix/store/3zqnfpfk8ifc3a3k1hyhrgdyjjbv9mw7-execline-2.9.8.1-man/share/man/man7/execline-exitcodes.7.gz&#x27;
&#x27;/nix/store/c2hixvx0njm9rmwyg2fbzcwj6cgaqp4a-execline-man-pages-2.9.8.1.3/share/man/man7/execline-grammar.7.gz&#x27; -&gt; &#x27;/nix/store/3zqnfpfk8ifc3a3k1hyhrgdyjjbv9mw7-execline-2.9.8.1-man/share/man/man7/execline-grammar.7.gz&#x27;
&#x27;/nix/store/c2hixvx0njm9rmwyg2fbzcwj6cgaqp4a-execline-man-pages-2.9.8.1.3/share/man/man7/execline-pushenv.7.gz&#x27; -&gt; &#x27;/nix/store/3zqnfpfk8ifc3a3k1hyhrgdyjjbv9mw7-execline-2.9.8.1-man/share/man/man7/execline-pushenv.7.gz&#x27;
&#x27;/nix/store/c2hixvx0njm9rmwyg2fbzcwj6cgaqp4a-execline-man-pages-2.9.8.1.3/share/man/man7/execline-substitute.7.gz&#x27; -&gt; &#x27;/nix/store/3zqnfpfk8ifc3a3k1hyhrgdyjjbv9mw7-execline-2.9.8.1-man/share/man/man7/execline-substitute.7.gz&#x27;
&#x27;/nix/store/c2hixvx0njm9rmwyg2fbzcwj6cgaqp4a-execline-man-pages-2.9.8.1.3/share/man/man7/execline-transform.7.gz&#x27; -&gt; &#x27;/nix/store/3zqnfpfk8ifc3a3k1hyhrgdyjjbv9mw7-execline-2.9.8.1-man/share/man/man7/execline-transform.7.gz&#x27;
&#x27;/nix/store/c2hixvx0njm9rmwyg2fbzcwj6cgaqp4a-execline-man-pages-2.9.8.1.3/share/man/man7/execline-why.7.gz&#x27; -&gt; &#x27;/nix/store/3zqnfpfk8ifc3a3k1hyhrgdyjjbv9mw7-execline-2.9.8.1-man/share/man/man7/execline-why.7.gz&#x27;
/nix/store/4zq2zwlib2j7bskh69lng884l12m210m-execlineb-wrapper.c:13:10: fatal error: skalibs/strerr2.h: No such file or directory
   13 | #include &lt;skalibs/strerr2.h&gt;
      |          ^~~~~~~~~~~~~~~~~~~
compilation terminated.</pre>

sdnotify-wrapper
<pre>/nix/store/ri6mhxfpmhkykvrpdpw03mpdaynwh8wm-sdnotify-wrapper.c:65:10: fatal error: skalibs/strerr2.h: No such file or directory
   65 | #include &lt;skalibs/strerr2.h&gt;
      |          ^~~~~~~~~~~~~~~~~~~
compilation terminated.</pre>
