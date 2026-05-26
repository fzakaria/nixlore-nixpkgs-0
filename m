From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Thunderbird: 150.0.2 -> 151.0.1
Date: Tue, 26 May 2026 18:42:04 +0000
Message-ID: <524533.c4547494899@nixpkgs.nixlore.dev>
In-Reply-To: <524533@nixpkgs.nixlore.dev>
References: <524533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524533#issuecomment-4547494899
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 0:05.27(B Determining COMM source information from environment...(B(B
 0:05.27(B Traceback (most recent call last):(B(B
 0:05.27(B   File "/build/thunderbird-151.0.1/configure.py", line 375, in <module>(B(B
 0:05.27(B     sys.exit(main(sys.argv))(B(B
 0:05.28(B              ~~~~^^^^^^^^^^(B(B
 0:05.28(B   File "/build/thunderbird-151.0.1/configure.py", line 174, in main(B(B
 0:05.28(B     sandbox.run()(B(B
 0:05.28(B     ~~~~~~~~~~~^^(B(B
 0:05.28(B   File "/build/thunderbird-151.0.1/python/mozbuild/mozbuild/configure/__init__.py", line 521, in run(B(B
 0:05.28(B     self._value_for(option)(B(B
 0:05.28(B     ~~~~~~~~~~~~~~~^^^^^^^^(B(B
 0:05.28(B   File "/build/thunderbird-151.0.1/python/mozbuild/mozbuild/configure/__init__.py", line 626, in _value_for(B(B
 0:05.28(B     return self._value_for_option(obj)(B(B
 0:05.28(B            ~~~~~~~~~~~~~~~~~~~~~~^^^^^(B(B
 0:05.28(B   File "/build/thunderbird-151.0.1/python/mozbuild/mozbuild/configure/__init__.py", line 652, in _value_for_option(B(B
 0:05.28(B     value = self._resolve(implied_option.value)(B(B
 0:05.28(B   File "/build/thunderbird-151.0.1/python/mozbuild/mozbuild/configure/__init__.py", line 614, in _resolve(B(B
 0:05.28(B     return self._value_for_depends(self._depends[arg])(B(B
 0:05.28(B            ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^(B(B
 0:05.28(B   File "/build/thunderbird-151.0.1/python/mozbuild/mozbuild/configure/__init__.py", line 632, in _value_for_depends(B(B
 0:05.28(B     value = obj.result()(B(B
 0:05.28(B   File "/build/thunderbird-151.0.1/python/mozbuild/mozbuild/configure/__init__.py", line 156, in result(B(B
 0:05.28(B     resolved_args = [self.sandbox._value_for(d) for d in self.dependencies](B(B
 0:05.28(B                      ~~~~~~~~~~~~~~~~~~~~~~~^^^(B(B
 0:05.28(B   File "/build/thunderbird-151.0.1/python/mozbuild/mozbuild/configure/__init__.py", line 623, in _value_for(B(B
 0:05.28(B     return self._value_for_depends(obj)(B(B
 0:05.28(B            ~~~~~~~~~~~~~~~~~~~~~~~^^^^^(B(B
 0:05.28(B   File "/build/thunderbird-151.0.1/python/mozbuild/mozbuild/configure/__init__.py", line 632, in _value_for_depends(B(B
 0:05.28(B     value = obj.result()(B(B
 0:05.28(B   File "/build/thunderbird-151.0.1/python/mozbuild/mozbuild/configure/__init__.py", line 156, in result(B(B
 0:05.28(B     resolved_args = [self.sandbox._value_for(d) for d in self.dependencies](B(B
 0:05.28(B                      ~~~~~~~~~~~~~~~~~~~~~~~^^^(B(B
 0:05.28(B   File "/build/thunderbird-151.0.1/python/mozbuild/mozbuild/configure/__init__.py", line 623, in _value_for(B(B
 0:05.28(B     return self._value_for_depends(obj)(B(B
 0:05.28(B            ~~~~~~~~~~~~~~~~~~~~~~~^^^^^(B(B
 0:05.28(B   File "/build/thunderbird-151.0.1/python/mozbuild/mozbuild/configure/__init__.py", line 632, in _value_for_depends(B(B
 0:05.28(B     value = obj.result()(B(B
 0:05.28(B   File "/build/thunderbird-151.0.1/python/mozbuild/mozbuild/configure/__init__.py", line 156, in result(B(B
 0:05.28(B     resolved_args = [self.sandbox._value_for(d) for d in self.dependencies](B(B
 0:05.28(B                      ~~~~~~~~~~~~~~~~~~~~~~~^^^(B(B
 0:05.28(B   File "/build/thunderbird-151.0.1/python/mozbuild/mozbuild/configure/__init__.py", line 623, in _value_for(B(B
 0:05.28(B     return self._value_for_depends(obj)(B(B
 0:05.28(B            ~~~~~~~~~~~~~~~~~~~~~~~^^^^^(B(B
 0:05.28(B   File "/build/thunderbird-151.0.1/python/mozbuild/mozbuild/configure/__init__.py", line 632, in _value_for_depends(B(B
 0:05.28(B     value = obj.result()(B(B
 0:05.28(B   File "/build/thunderbird-151.0.1/python/mozbuild/mozbuild/configure/__init__.py", line 157, in result(B(B
 0:05.28(B     return self._func(*resolved_args)(B(B
 0:05.28(B            ~~~~~~~~~~^^^^^^^^^^^^^^^^(B(B
 0:05.28(B   File "/build/thunderbird-151.0.1/python/mozbuild/mozbuild/configure/__init__.py", line 1280, in wrapped(B(B
 0:05.28(B     return new_func(*args, **kwargs)(B(B
 0:05.28(B   File "/build/thunderbird-151.0.1/comm/build/moz.configure/gecko_source.configure", line 54, in get_sourcestamp(B(B
 0:05.28(B     log.warn("sourcestamp.txt is corrupt!")(B(B
 0:05.28(B     ^^^^^^^^(B(B
 0:05.28(B AttributeError: 'ReadOnlyNamespace' object has no attribute 'warn'(B(B
 0:05.47(B E(B *** Fix above errors and then restart with "./mach build"(B(B
```
https://bugzilla.mozilla.org/show_bug.cgi?id=2040877
