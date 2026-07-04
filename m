From: "Berna-L" <Berna-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Iosevka: 34.7.0 build error on macOS Tahoe 26.5.2
Date: Sat, 04 Jul 2026 12:24:19 +0000
Message-ID: <538358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538358
X-GitHub-Login: Berna-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Build fails.

### Steps to reproduce

Run `nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz -p iosevka` on macOS Tahoe 26.5.2 (or maybe other versions, but couldn't test) on an aarch64 Mac.

### Expected behaviour

Should build correctly.

### Screenshots

_No response_

### Relevant log output
```console
(node:14028) Warning: File descriptor 45 closed but not opened in unmanaged mode
(Use `node --trace-warnings ...` to show where the warning was created)

  #  /nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node[14028]: auto node::fs::ReadFileUtf8(const FunctionCallbackInfo<Value> &)::(anonymous class)::operator()() const at ../../src/node_file.cc:2770
  #  Assertion failed: (0) == (uv_fs_close(nullptr, &req, file, nullptr))

----- Native stack trace -----

 1: 0x103f8e53c node::Assert(node::AssertionInfo const&) [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
 2: 0x102427a90 node::fs::ReadFileUtf8(v8::FunctionCallbackInfo<v8::Value> const&) [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
 3: 0x10342a818 Builtins_CallApiCallbackGeneric [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
 4: 0x37005dfe8 
 5: 0x37007d5d8 
 6: 0x3701010c4 
 7: 0x370100624 
 8: 0x370100d20 
 9: 0x37011412c 
10: 0x37010d3d4 
11: 0x370106e9c 
12: 0x37010ce6c 
13: 0x103428bec Builtins_InterpreterEntryTrampoline [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
14: 0x37007fb08 
15: 0x3701007cc 
16: 0x370100d20 
17: 0x37011412c 
18: 0x37010d3d4 
19: 0x370106e9c 
20: 0x37010ce6c 
21: 0x103428bec Builtins_InterpreterEntryTrampoline [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
22: 0x37007fb08 
23: 0x3701007cc 
24: 0x370100d20 
25: 0x37011412c 
26: 0x37010d3d4 
27: 0x370106e9c 
28: 0x37010ce6c 
29: 0x103428bec Builtins_InterpreterEntryTrampoline [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
30: 0x37007fb08 
31: 0x3701007cc 
32: 0x370100d20 
33: 0x370044d08 
34: 0x37007ebfc 
35: 0x370106e9c 
36: 0x37007f23c 
37: 0x103428bec Builtins_InterpreterEntryTrampoline [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
38: 0x37007fb08 
39: 0x3701007cc 
40: 0x370100d20 
41: 0x370044d08 
42: 0x37007ebfc 
43: 0x370106e9c 
44: 0x37007f23c 
45: 0x103428bec Builtins_InterpreterEntryTrampoline [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
46: 0x103428bec Builtins_InterpreterEntryTrampoline [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
47: 0x103428bec Builtins_InterpreterEntryTrampoline [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
48: 0x103428bec Builtins_InterpreterEntryTrampoline [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
49: 0x103428bec Builtins_InterpreterEntryTrampoline [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
50: 0x103428bec Builtins_InterpreterEntryTrampoline [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
51: 0x103428bec Builtins_InterpreterEntryTrampoline [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
52: 0x103428bec Builtins_InterpreterEntryTrampoline [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
53: 0x1034268cc Builtins_JSEntryTrampoline [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
54: 0x103426570 Builtins_JSEntry [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
55: 0x1028522d4 v8::internal::(anonymous namespace)::Invoke(v8::internal::Isolate*, v8::internal::(anonymous namespace)::InvokeParams const&) [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
56: 0x102851c4c v8::internal::Execution::Call(v8::internal::Isolate*, v8::internal::DirectHandle<v8::internal::Object>, v8::internal::DirectHandle<v8::internal::Object>, v8::base::Vector<v8::internal::DirectHandle<v8::internal::Object> const>) [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
57: 0x1026a1a28 v8::Function::Call(v8::Isolate*, v8::Local<v8::Context>, v8::Local<v8::Value>, int, v8::Local<v8::Value>*) [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
58: 0x1023b085c node::loader::ModuleWrap::SyntheticModuleEvaluationStepsCallback(v8::Local<v8::Context>, v8::Local<v8::Module>) [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
59: 0x102d0971c v8::internal::SyntheticModule::Evaluate(v8::internal::Isolate*, v8::internal::DirectHandle<v8::internal::SyntheticModule>) [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
60: 0x102c99d70 v8::internal::Module::Evaluate(v8::internal::Isolate*, v8::internal::Handle<v8::internal::Module>) [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
61: 0x102ceece4 v8::internal::SourceTextModule::InnerModuleEvaluation(v8::internal::Isolate*, v8::internal::Handle<v8::internal::SourceTextModule>, v8::internal::ZoneForwardList<v8::internal::Handle<v8::internal::SourceTextModule>>*, unsigned int*) [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
62: 0x102ceed8c v8::internal::SourceTextModule::InnerModuleEvaluation(v8::internal::Isolate*, v8::internal::Handle<v8::internal::SourceTextModule>, v8::internal::ZoneForwardList<v8::internal::Handle<v8::internal::SourceTextModule>>*, unsigned int*) [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
63: 0x102ceed8c v8::internal::SourceTextModule::InnerModuleEvaluation(v8::internal::Isolate*, v8::internal::Handle<v8::internal::SourceTextModule>, v8::internal::ZoneForwardList<v8::internal::Handle<v8::internal::SourceTextModule>>*, unsigned int*) [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
64: 0x102cee928 v8::internal::SourceTextModule::Evaluate(v8::internal::Isolate*, v8::internal::Handle<v8::internal::SourceTextModule>) [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
65: 0x102c99d2c v8::internal::Module::Evaluate(v8::internal::Isolate*, v8::internal::Handle<v8::internal::Module>) [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
66: 0x10268e61c v8::Module::Evaluate(v8::Local<v8::Context>) [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
67: 0x1023b1a10 node::loader::ModuleWrap::Evaluate(v8::FunctionCallbackInfo<v8::Value> const&) [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
68: 0x10342a818 Builtins_CallApiCallbackGeneric [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
69: 0x103428bec Builtins_InterpreterEntryTrampoline [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
70: 0x1034677e8 Builtins_AsyncFunctionAwaitResolveClosure [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
71: 0x10353ce58 Builtins_PromiseFulfillReactionJob [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
72: 0x103456bd0 Builtins_RunMicrotasks [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
73: 0x1034267b0 Builtins_JSRunMicrotasksEntry [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
74: 0x10285228c v8::internal::(anonymous namespace)::Invoke(v8::internal::Isolate*, v8::internal::(anonymous namespace)::InvokeParams const&) [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
75: 0x102852cbc v8::internal::(anonymous namespace)::InvokeWithTryCatch(v8::internal::Isolate*, v8::internal::(anonymous namespace)::InvokeParams const&) [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
76: 0x102852e80 v8::internal::Execution::TryRunMicrotasks(v8::internal::Isolate*, v8::internal::MicrotaskQueue*) [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
77: 0x102888868 v8::internal::MicrotaskQueue::RunMicrotasks(v8::internal::Isolate*) [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
78: 0x102889304 v8::internal::MicrotaskQueue::PerformCheckpoint(v8::Isolate*) [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
79: 0x10342a818 Builtins_CallApiCallbackGeneric [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
80: 0x103428bec Builtins_InterpreterEntryTrampoline [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
81: 0x1034268cc Builtins_JSEntryTrampoline [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
82: 0x103426570 Builtins_JSEntry [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
83: 0x1028522d4 v8::internal::(anonymous namespace)::Invoke(v8::internal::Isolate*, v8::internal::(anonymous namespace)::InvokeParams const&) [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
84: 0x102851c4c v8::internal::Execution::Call(v8::internal::Isolate*, v8::internal::DirectHandle<v8::internal::Object>, v8::internal::DirectHandle<v8::internal::Object>, v8::base::Vector<v8::internal::DirectHandle<v8::internal::Object> const>) [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
85: 0x1026a1a28 v8::Function::Call(v8::Isolate*, v8::Local<v8::Context>, v8::Local<v8::Value>, int, v8::Local<v8::Value>*) [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
86: 0x1022f7970 node::InternalCallbackScope::Close() [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
87: 0x1022f7bbc node::InternalMakeCallback(node::Environment*, v8::Local<v8::Object>, v8::Local<v8::Object>, v8::Local<v8::Function>, int, v8::Local<v8::Value>*, node::async_context, v8::Local<v8::Value>) [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
88: 0x102311f74 node::AsyncWrap::MakeCallback(v8::Local<v8::Function>, int, v8::Local<v8::Value>*) [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
89: 0x1024788d0 node::worker::MessagePort::OnMessage(node::worker::MessagePort::MessageProcessingMode) [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
90: 0x1061e555c uv__async_io [/nix/store/3ac94dm01mp71swz0hz63zq4zgrxgdws-libuv-1.52.1/lib/libuv.1.dylib]
91: 0x1061fb788 uv__io_poll [/nix/store/3ac94dm01mp71swz0hz63zq4zgrxgdws-libuv-1.52.1/lib/libuv.1.dylib]
92: 0x1061e6088 uv_run [/nix/store/3ac94dm01mp71swz0hz63zq4zgrxgdws-libuv-1.52.1/lib/libuv.1.dylib]
93: 0x1022f8fa4 node::SpinEventLoopInternal(node::Environment*) [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
94: 0x10255682c node::worker::Worker::Run() [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
95: 0x10255c4dc node::worker::Worker::StartThread(v8::FunctionCallbackInfo<v8::Value> const&)::$_0::__invoke(void*) [/nix/store/hnksp0i3h476mak0x1np8x2nqnajhv4f-nodejs-slim-24.16.0/bin/node]
96: 0x189201c58 _pthread_start [/usr/lib/system/libsystem_pthread.dylib]
97: 0x1891fcc1c thread_start [/usr/lib/system/libsystem_pthread.dylib]

----- JavaScript stack trace -----

1: readFileSync (node:fs:441:20)
2: defaultLoadImpl (node:internal/modules/cjs/loader:1190:17)
3: loadSource (node:internal/modules/cjs/loader:1880:20)
4: node:internal/modules/cjs/loader:1978:44
5: node:internal/modules/cjs/loader:1577:32
6: node:internal/modules/cjs/loader:1379:12
7: wrapModuleLoad (node:internal/modules/cjs/loader:255:19)
8: node:internal/modules/cjs/loader:1600:12
9: require (node:internal/modules/helpers:153:16)
10: /nix/var/nix/b/0hddw6cdgx2n6xbrva3l12kiqn/source/node_modules/@ot-builder/io-bin-metadata/lib/main/index.js:15:23


/nix/store/2di2pwl630hsjlhn517wj4wz6sniwm1m-stdenv-darwin/setup: line 1777: 14004 Abort trap: 6              npm run build --no-update-notifier --targets ttf::"$pname" -- --jCmd=$NIX_BUILD_CORES --verbosity=9
     14005 Done                       | cat
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.94.2
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/bernardo/.config/nix/nix.conf:/Users/bernardo/.nix-profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/bernardo/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/fj6bxnmn79an3hsxq0wqd9xncqd9aypb-lix-2.94.2/share`
 - nixpkgs: `/nix/store/pfwrb65dsv8phlsf1m98bvz11cvgb290-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@lunik1

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/538358
