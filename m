From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matio: 1.5.29 -> 1.5.30
Date: Mon, 22 Jun 2026 03:28:18 +0000
Message-ID: <533397.c4764434602@nixpkgs.nixlore.dev>
In-Reply-To: <533397@nixpkgs.nixlore.dev>
References: <533397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533397#issuecomment-4764434602
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 533397`
Commit: `50eb9777b9ec508be9c9cae873ad1be94cbd3b4b`

---
### `x86_64-linux`

  :x: 13 packages failed to build:

- documenso
- mathematica
- mathematica-cuda
- mathematica-webdoc
- mathematica-webdoc-cuda
- python314Packages.aligator
- python314Packages.crocoddyl
- python314Packages.example-robot-data
- python314Packages.mim-solvers
- python314Packages.ndcurves
- python314Packages.pinocchio
- python314Packages.tsid
- repath-studio

  :white_check_mark: 89 packages built:

- aligator
- bluesky-pds
- btc-rpc-explorer
- casadi
- chatd
- convertx
- copyparty-full-buggy
- copyparty-most
- crocoddyl
- docuseal
- ente-desktop
- factoriolab
- faircamp
- fastmail-desktop
- gancio
- gnss-sdr
- haskellPackages.casadi-bindings-internal
- haskellPackages.gi-vips
- iio-oscilloscope
- imaginary
- imgproxy
- immich
- labplot
- lanraragi
- lemmy-ui
- librechat
- mastodon
- matio
- mim-solvers
- musicfree-desktop
- ndcurves
- netlify-cli
- nip2
- opencloud
- papra
- photoprism
- pinocchio
- pleroma
- previewqt
- proxsuite
- psitransfer
- python313Packages.aerosandbox
- python313Packages.aligator
- python313Packages.casadi
- python313Packages.crocoddyl
- python313Packages.emmiai-noether
- python313Packages.example-robot-data
- python313Packages.fast-simplification
- python313Packages.gstools
- python313Packages.mim-solvers
- python313Packages.ndcurves
- python313Packages.neuralfoil
- python313Packages.pinocchio
- python313Packages.piqp
- python313Packages.proxsuite
- python313Packages.pykrige
- python313Packages.pyvips
- python313Packages.pyvista
- python313Packages.qpsolvers
- python313Packages.scooby
- python313Packages.tsid
- python314Packages.aerosandbox
- python314Packages.casadi
- python314Packages.emmiai-noether
- python314Packages.fast-simplification
- python314Packages.gstools
- python314Packages.neuralfoil
- python314Packages.piqp
- python314Packages.proxsuite
- python314Packages.pykrige
- python314Packages.pyvips
- python314Packages.pyvista
- python314Packages.qpsolvers
- python314Packages.scooby
- rocketchat-desktop
- rubyPackages.ruby-vips (rubyPackages_3_4.ruby-vips)
- rubyPackages_3_3.ruby-vips
- rubyPackages_4_0.ruby-vips
- sharkey
- snapweb
- sure
- tsid
- ueberzugpp
- vips
- vips_8_17
- vipsdisp
- waveterm
- ytfzf
- zipline

---

Error logs: `x86_64-linux`

documenso
<pre>npm error gyp ERR! cwd /build/source/node_modules/canvas
npm error gyp ERR! node -v v24.15.0
npm error gyp ERR! node-gyp -v v12.2.0
npm error gyp ERR! $npm_package_name canvas
npm error gyp ERR! $npm_package_version 2.11.2
npm error gyp ERR! not ok
npm error node-pre-gyp ERR! build error
npm error node-pre-gyp ERR! stack Error: Failed to execute &#x27;/nix/store/q1r7qkrnbhakljr4j228v2yi2874jkl9-nodejs-slim-24.15.0/bin/node /nix/store/mm1a1wnphf568znv8jsz1gf4476yjhzm-nodejs-slim-24.15.0-npm/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js build --fallback-to-build --update-binary --module=/build/source/node_modules/canvas/build/Release/canvas.node --module_name=canvas --module_path=/build/source/node_modules/canvas/build/Release --napi_version=10 --node_abi_napi=napi --napi_build_version=0 --node_napi_label=node-v137&#x27; (1)
npm error node-pre-gyp ERR! stack     at ChildProcess.&lt;anonymous&gt; (/build/source/node_modules/@mapbox/node-pre-gyp/lib/util/compile.js:89:23)
npm error node-pre-gyp ERR! stack     at ChildProcess.emit (node:events:509:28)
npm error node-pre-gyp ERR! stack     at maybeClose (node:internal/child_process:1124:16)
npm error node-pre-gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:306:5)
npm error node-pre-gyp ERR! System Linux 6.18.34
npm error node-pre-gyp ERR! command &quot;/nix/store/q1r7qkrnbhakljr4j228v2yi2874jkl9-nodejs-slim-24.15.0/bin/node&quot; &quot;/build/source/node_modules/.bin/node-pre-gyp&quot; &quot;install&quot; &quot;--fallback-to-build&quot; &quot;--update-binary&quot;
npm error node-pre-gyp ERR! cwd /build/source/node_modules/canvas
npm error node-pre-gyp ERR! node -v v24.15.0
npm error node-pre-gyp ERR! node-pre-gyp -v v1.0.11
npm error node-pre-gyp ERR! not ok
npm error Log files were not written due to an error writing to the directory: /nix/store/m4d0hckndwadljinshlbzmbfcbz8xcmg-documenso-1.12.6-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>

python314Packages.pinocchio
<pre>   53 |           const std::string to_class_name = bp::extract&lt;std::string&gt;(to_class_obj.attr(&quot;__name__&quot;));
      |                                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In member function &#x27;std::__cxx11::basic_string&lt;_CharT, _Traits, _Alloc&gt;::size_type std::__cxx11::basic_string&lt;_CharT, _Traits, _Alloc&gt;::size() const [with _CharT = char; _Traits = std::char_traits&lt;char&gt;; _Alloc = std::allocator&lt;char&gt;]&#x27;,
    inlined from &#x27;std::__cxx11::basic_string&lt;_CharT, _Traits, _Alloc&gt;::size_type std::__cxx11::basic_string&lt;_CharT, _Traits, _Alloc&gt;::length() const [with _CharT = char; _Traits = std::char_traits&lt;char&gt;; _Alloc = std::allocator&lt;char&gt;]&#x27; at /nix/store/qxaq7jz61a6zkr2mq49i0zvqip2m2jj8-gcc-15.2.0/include/c++/15.2.0/bits/basic_string.h:1176:20,
    inlined from &#x27;std::__cxx11::basic_string&lt;_CharT, _Traits, _Alloc&gt;::basic_string(const std::__cxx11::basic_string&lt;_CharT, _Traits, _Alloc&gt;&amp;) [with _CharT = char; _Traits = std::char_traits&lt;char&gt;; _Alloc = std::allocator&lt;char&gt;]&#x27; at /nix/store/qxaq7jz61a6zkr2mq49i0zvqip2m2jj8-gcc-15.2.0/include/c++/15.2.0/bits/basic_string.h:617:20,
    inlined from &#x27;static void pinocchio::python::ExposeConstructorByCastVisitor&lt;_From, _To&gt;::expose_constructor() [with From = pinocchio::RigidConstraintModelTpl&lt;double, 0&gt;; To = pinocchio::RigidConstraintModelTpl&lt;double, 0&gt;; _From = pinocchio::RigidConstraintModelTpl&lt;double, 0&gt;; _To = pinocchio::RigidConstraintModelTpl&lt;double, 0&gt;]&#x27; at /build/source/include/pinocchio/bindings/python/utils/cast.hpp:51:29:
/nix/store/qxaq7jz61a6zkr2mq49i0zvqip2m2jj8-gcc-15.2.0/include/c++/15.2.0/bits/basic_string.h:1165:19: warning: &#x27;*(const std::__cxx11::basic_string&lt;char, std::char_traits&lt;char&gt;, std::allocator&lt;char&gt; &gt;*)((char*)&amp;&lt;unnamed&gt; + offsetof(boost::python::extract&lt;std::__cxx11::basic_string&lt;char, std::char_traits&lt;char&gt;, std::allocator&lt;char&gt; &gt; &gt;,boost::python::extract&lt;std::__cxx11::basic_string&lt;char, std::char_traits&lt;char&gt;, std::allocator&lt;char&gt; &gt; &gt;::&lt;unnamed&gt;.boost::python::converter::extract_rvalue&lt;std::__cxx11::basic_string&lt;char, std::char_traits&lt;char&gt;, std::allocator&lt;char&gt; &gt; &gt;::m_data.boost::python::converter::rvalue_from_python_data&lt;std::__cxx11::basic_string&lt;char, std::char_traits&lt;char&gt;, std::allocator&lt;char&gt; &gt; &gt;::&lt;unnamed&gt;.boost::python::converter::rvalue_from_python_storage&lt;std::__cxx11::basic_string&lt;char, std::char_traits&lt;char&gt;, std::allocator&lt;char&gt; &gt; &gt;::storage)).std::__cxx11::basic_string&lt;char&gt;::_M_string_length&#x27; may be used uninitialized [-Wmaybe-uninitialized]
 1165 |         size_type __sz = _M_string_length;
      |                   ^~~~
/build/source/include/pinocchio/bindings/python/utils/cast.hpp: In static member function &#x27;static void pinocchio::python::ExposeConstructorByCastVisitor&lt;_From, _To&gt;::expose_constructor() [with From = pinocchio::RigidConstraintModelTpl&lt;double, 0&gt;; To = pinocchio::RigidConstraintModelTpl&lt;double, 0&gt;; _From = pinocchio::RigidConstraintModelTpl&lt;double, 0&gt;; _To = pinocchio::RigidConstraintModelTpl&lt;double, 0&gt;]&#x27;:
/build/source/include/pinocchio/bindings/python/utils/cast.hpp:52:17: note: &#x27;&lt;anonymous&gt;&#x27; declared here
   52 |             bp::extract&lt;std::string&gt;(to_class_obj.attr(&quot;__module__&quot;));
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make[2]: Leaving directory &#x27;/build/source/build&#x27;
make[1]: *** [CMakeFiles/Makefile2:2816: bindings/python/CMakeFiles/pinocchio_pywrap_default.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
make[2]: Leaving directory &#x27;/build/source/build&#x27;
make[1]: *** [CMakeFiles/Makefile2:2848: bindings/python/CMakeFiles/pinocchio_pywrap_casadi.dir/all] Error 2
make[1]: Leaving directory &#x27;/build/source/build&#x27;
make: *** [Makefile:149: all] Error 2</pre>

repath-studio
<pre>Picked up JAVA_TOOL_OPTIONS: -Duser.home=/nix/store/qbdbhr15wdkjdpi8xnysv1m5x9qy4h3k-repath-studio-0.4.15-clojure-home
[:karma-test] Compiling ...
[:karma-test] Build completed. (583 files, 583 compiled, 0 warnings, 187.63s)
npm warn Unknown env config &quot;nodedir&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config &quot;platform&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config &quot;arch&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
21 06 2026 23:35:04.430:INFO [karma-server]: Karma v6.4.4 server started at http://localhost:9876/
21 06 2026 23:35:04.441:INFO [launcher]: Launching browsers ChromeHeadlessNoSandbox with concurrency unlimited
21 06 2026 23:35:04.464:INFO [launcher]: Starting browser ChromeHeadless
21 06 2026 23:35:07.913:INFO [Chrome Headless 149.0.0.0 (Linux 0.0.0)]: Connected on socket 9TnU7C1mw95BnKp1AAAB with id 13412419
LOG: &#x27;Testing a11y-test&#x27;
.
LOG: &#x27;Testing action-test&#x27;
.
LOG: &#x27;Testing app-test&#x27;
..21 06 2026 23:35:39.752:WARN [Chrome Headless 149.0.0.0 (Linux 0.0.0)]: Disconnected (0 times) reconnect failed before timeout of 2000ms (ping timeout)

Chrome Headless 149.0.0.0 (Linux 0.0.0) ERROR
  Disconnected reconnect failed before timeout of 2000ms (ping timeout)
Chrome Headless 149.0.0.0 (Linux 0.0.0): Executed 4 of 78 DISCONNECTED (18.801 secs / 3.741 secs)</pre>
