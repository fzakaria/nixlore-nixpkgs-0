From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.awscrt: link system aws libraries
Date: Thu, 10 Dec 2026 05:13:20 +0000
Message-ID: <596784.c7575849778@nixpkgs.nixlore.dev>
In-Reply-To: <596784@nixpkgs.nixlore.dev>
References: <596784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596784#issuecomment-7575849778
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 596784 --package python3Packages.awscrt`
Commit: `37793c792dfd78f6e000d5ab1979232c54d2f23c`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- python3Packages.awscrt

---

python3Packages.awscrt
<pre>gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -DPy_LIMITED_API=0x030D0000 -I/nix/store/640w04dkwzx66lfzffjiz8h5a4kcgwvf-python3-3.14.11/include/python3.14 -c source/event_stream_rpc_client_connection.c -o build/temp.linux-x86_64-cpython-314/source/event_stream_rpc_client_connection.o -Wno-strict-aliasing -std=gnu99
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -DPy_LIMITED_API=0x030D0000 -I/nix/store/640w04dkwzx66lfzffjiz8h5a4kcgwvf-python3-3.14.11/include/python3.14 -c source/event_stream_rpc_client_continuation.c -o build/temp.linux-x86_64-cpython-314/source/event_stream_rpc_client_continuation.o -Wno-strict-aliasing -std=gnu99
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -DPy_LIMITED_API=0x030D0000 -I/nix/store/640w04dkwzx66lfzffjiz8h5a4kcgwvf-python3-3.14.11/include/python3.14 -c source/http_connection.c -o build/temp.linux-x86_64-cpython-314/source/http_connection.o -Wno-strict-aliasing -std=gnu99
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -DPy_LIMITED_API=0x030D0000 -I/nix/store/640w04dkwzx66lfzffjiz8h5a4kcgwvf-python3-3.14.11/include/python3.14 -c source/http_headers.c -o build/temp.linux-x86_64-cpython-314/source/http_headers.o -Wno-strict-aliasing -std=gnu99
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -DPy_LIMITED_API=0x030D0000 -I/nix/store/640w04dkwzx66lfzffjiz8h5a4kcgwvf-python3-3.14.11/include/python3.14 -c source/http_message.c -o build/temp.linux-x86_64-cpython-314/source/http_message.o -Wno-strict-aliasing -std=gnu99
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -DPy_LIMITED_API=0x030D0000 -I/nix/store/640w04dkwzx66lfzffjiz8h5a4kcgwvf-python3-3.14.11/include/python3.14 -c source/http_proxy.c -o build/temp.linux-x86_64-cpython-314/source/http_proxy.o -Wno-strict-aliasing -std=gnu99
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -DPy_LIMITED_API=0x030D0000 -I/nix/store/640w04dkwzx66lfzffjiz8h5a4kcgwvf-python3-3.14.11/include/python3.14 -c source/http_stream.c -o build/temp.linux-x86_64-cpython-314/source/http_stream.o -Wno-strict-aliasing -std=gnu99
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -DPy_LIMITED_API=0x030D0000 -I/nix/store/640w04dkwzx66lfzffjiz8h5a4kcgwvf-python3-3.14.11/include/python3.14 -c source/io.c -o build/temp.linux-x86_64-cpython-314/source/io.o -Wno-strict-aliasing -std=gnu99
source/io.c: In function ‘aws_py_event_loop_group_new_static_default’:
source/io.c:214:23: error: implicit declaration of function ‘aws_event_loop_group_new_static_default’; did you mean ‘aws_py_event_loop_group_new_static_default’? [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  214 |     binding-&gt;native = aws_event_loop_group_new_static_default(allocator, &amp;shutdown_options);
      |                       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                       aws_py_event_loop_group_new_static_default
source/io.c:214:21: error: assignment to ‘struct aws_event_loop_group *’ from ‘int’ makes pointer from integer without a cast [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wint-conversion-Wint-conversion8;;]
  214 |     binding-&gt;native = aws_event_loop_group_new_static_default(allocator, &amp;shutdown_options);
      |                     ^
error: Command &#x27;[&#x27;gcc&#x27;, &#x27;-fno-strict-overflow&#x27;, &#x27;-Wsign-compare&#x27;, &#x27;-DNDEBUG&#x27;, &#x27;-g&#x27;, &#x27;-O3&#x27;, &#x27;-Wall&#x27;, &#x27;-fPIC&#x27;, &#x27;-DPy_LIMITED_API=0x030D0000&#x27;, &#x27;-I/nix/store/640w04dkwzx66lfzffjiz8h5a4kcgwvf-python3-3.14.11/include/python3.14&#x27;, &#x27;-c&#x27;, &#x27;source/io.c&#x27;, &#x27;-o&#x27;, &#x27;build/temp.linux-x86_64-cpython-314/source/io.o&#x27;, &#x27;-Wno-strict-aliasing&#x27;, &#x27;-std=gnu99&#x27;]&#x27; returned non-zero exit status 1.

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
