From: "thetayloredman" <thetayloredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: fix builds and unbreak on darwin
Date: Sat, 31 Oct 2026 23:36:44 +0000
Message-ID: <581583.c6550658907@nixpkgs.nixlore.dev>
In-Reply-To: <581583@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583#issuecomment-6550658907
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 581583`
Commit: `89d55244bc9e33fdd261cd8a0df4562a155c12d1`

---
### `aarch64-darwin`

  ❌ 4 packages failed to build:

- python313Packages.monosat
- python314Packages.fastnlo-toolkit
- python314Packages.monosat
- python313Packages.fastnlo-toolkit

  ✅ 46 packages built:

- acme-dns
- azurehound
- barrage
- bettercap
- bic
- bigloo
- chrony
- ciftilib
- coan
- cod
- conceal
- coturn
- dapl
- dapl-native
- dnsmonster
- alcom
- element
- docuseal
- evebox
- enigma
- fjo
- flex-ndax
- flitter
- gapcast
- fastnlo-toolkit
- git-chain
- git-instafix
- grit
- gwyddion
- hof
- inav-blackbox-tools
- jp2a
- jsign
- kea
- klog-rs
- lc0
- libmpd
- livedl
- gittyup
- mole
- monosat
- magika-cli
- omorfi
- motion
- pomodoro
- rsop

---

Error logs: `aarch64-darwin`

python313Packages.monosat
<pre>Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: monosat monosat.monosat_p
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_assertAtMostOne\)\ and\ not\ \(test_assertEqual\)
============================= test session starts ==============================
platform darwin -- Python 3.13.16, pytest-9.1.1, pluggy-1.6.0
rootdir: /nix/var/nix/builds/nix-61431-1863813374/source/src/monosat/api/python
collecting ...
collected 47 items / 2 deselected / 45 selected

tests/test_graph.py ......./nix/store/r920l67rva68fdv7zr1qni4cf3pa253a-pytest-check-hook/nix-support/setup-hook: line 23: 73959 Trace/BPT trap: 5          /nix/store/igbn577l0ylqad4ks9asxlprkjavfvg0-python3-3.13.16/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

python314Packages.fastnlo-toolkit
<pre>      |             ^
fastnlo_wrap.cc:5309:47: note: in instantiation of member function &#x27;swig::traits_asptr_stdseq&lt;std::vector&lt;std::vector&lt;std::pair&lt;int, int&gt;&gt;&gt;&gt;::asptr&#x27; requested here
 5309 |         return traits_asptr_stdseq&lt;std::vector&lt;T&gt; &gt;::asptr(obj, vec);
      |                                                      ^
fastnlo_wrap.cc:4280:32: note: in instantiation of member function &#x27;swig::traits_asptr&lt;std::vector&lt;std::vector&lt;std::pair&lt;int, int&gt;&gt;&gt;&gt;::asptr&#x27; requested here
 4280 |     return traits_asptr&lt;Type&gt;::asptr(obj, vptr);
      |                                ^
fastnlo_wrap.cc:21071:18: note: in instantiation of function template specialization &#x27;swig::asptr&lt;std::vector&lt;std::vector&lt;std::pair&lt;int, int&gt;&gt;&gt;&gt;&#x27; requested here
 21071 |     res4 = swig::asptr(obj3, &amp;ptr);
       |                  ^
fastnlo_wrap.cc:4363:9: note: explicitly cast the pointer to silence this warning
 4363 |         memset(v_def,0,sizeof(Type));
      |                ^
      |                (void*)
8 warnings and 5 errors generated.
make[2]: *** [Makefile:607: _fastnlo_la-fastnlo_wrap.lo] Error 1
make[2]: Leaving directory &#x27;/nix/var/nix/builds/nix-61431-1863810390/fastnlo_toolkit-2.5.0-2826/pyext&#x27;
make[1]: *** [Makefile:626: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-61431-1863810390/fastnlo_toolkit-2.5.0-2826&#x27;
make: *** [Makefile:557: all] Error 2</pre>

python314Packages.monosat
<pre>Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: monosat monosat.monosat_p
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_assertAtMostOne\)\ and\ not\ \(test_assertEqual\)
============================= test session starts ==============================
platform darwin -- Python 3.14.8, pytest-9.1.1, pluggy-1.6.0
rootdir: /nix/var/nix/builds/nix-61431-1863813375/source/src/monosat/api/python
collecting ...
collected 47 items / 2 deselected / 45 selected

tests/test_graph.py ......./nix/store/zxli8pznmxsx1i4p4vnwmpqc5a0brd30-pytest-check-hook/nix-support/setup-hook: line 23: 74219 Trace/BPT trap: 5          /nix/store/0jb1qn7qnpbz8774mq5k2c1p84gp0x76-python3-3.14.8/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>

python313Packages.fastnlo-toolkit
<pre>      |             ^
fastnlo_wrap.cc:5309:47: note: in instantiation of member function &#x27;swig::traits_asptr_stdseq&lt;std::vector&lt;std::vector&lt;std::pair&lt;int, int&gt;&gt;&gt;&gt;::asptr&#x27; requested here
 5309 |         return traits_asptr_stdseq&lt;std::vector&lt;T&gt; &gt;::asptr(obj, vec);
      |                                                      ^
fastnlo_wrap.cc:4280:32: note: in instantiation of member function &#x27;swig::traits_asptr&lt;std::vector&lt;std::vector&lt;std::pair&lt;int, int&gt;&gt;&gt;&gt;::asptr&#x27; requested here
 4280 |     return traits_asptr&lt;Type&gt;::asptr(obj, vptr);
      |                                ^
fastnlo_wrap.cc:21071:18: note: in instantiation of function template specialization &#x27;swig::asptr&lt;std::vector&lt;std::vector&lt;std::pair&lt;int, int&gt;&gt;&gt;&gt;&#x27; requested here
 21071 |     res4 = swig::asptr(obj3, &amp;ptr);
       |                  ^
fastnlo_wrap.cc:4363:9: note: explicitly cast the pointer to silence this warning
 4363 |         memset(v_def,0,sizeof(Type));
      |                ^
      |                (void*)
8 warnings and 5 errors generated.
make[2]: *** [Makefile:607: _fastnlo_la-fastnlo_wrap.lo] Error 1
make[2]: Leaving directory &#x27;/nix/var/nix/builds/nix-61431-1863813103/fastnlo_toolkit-2.5.0-2826/pyext&#x27;
make[1]: *** [Makefile:626: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-61431-1863813103/fastnlo_toolkit-2.5.0-2826&#x27;
make: *** [Makefile:557: all] Error 2</pre>
