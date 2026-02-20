From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroad: 0.27.1 -> 0.28.0
Date: Fri, 20 Feb 2026 01:18:55 +0000
Message-ID: <492298.c3931039914@nixpkgs.nixlore.dev>
In-Reply-To: <492298@nixpkgs.nixlore.dev>
References: <492298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492298#issuecomment-3931039914
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keeps crashing during gameplay every few minutes.

```
                #0  0x00005649b1424d40 _ZN10IGUIObject5TraceEP8JSTracerPv (/nix/store/l15i018a2bx93dd1rln5g46qpn6xi0ms-0ad-0.28.0/bin/0ad + 0x87ed40)
                #1  0x00007f87e7e7edce _ZN2js2gc9GCRuntime18traceRuntimeCommonEP8JSTracerNS1_18TraceOrMarkRuntimeE (libmozjs-128.so + 0x6e6dce)
                #2  0x00007f87e7e7ef2c _ZN2js2gc9GCRuntime22traceRuntimeForMajorGCEP8JSTracerRNS0_13AutoGCSessionE (libmozjs-128.so + 0x6e6f2c)
                #3  0x00007f87e7e48ca5 _ZN2js2gc9GCRuntime14beginMarkPhaseERNS0_13AutoGCSessionE (libmozjs-128.so + 0x6b0ca5)
                #4  0x00007f87e7e5b81a _ZN2js2gc9GCRuntime16incrementalSliceERNS_11SliceBudgetEN2JS8GCReasonEb (libmozjs-128.so + 0x6c381a)
                #5  0x00007f87e7e5be92 _ZN2js2gc9GCRuntime7gcCycleEbRKNS_11SliceBudgetEN2JS8GCReasonE (libmozjs-128.so + 0x6c3e92)
                #6  0x00007f87e7e5c14f _ZN2js2gc9GCRuntime7collectEbRKNS_11SliceBudgetEN2JS8GCReasonE (libmozjs-128.so + 0x6c414f)
                #7  0x00005649b0f4dce6 _ZN13ScriptContext18MaybeIncrementalGCEv (/nix/store/l15i018a2bx93dd1rln5g46qpn6xi0ms-0ad-0.28.0/bin/0ad + 0x3a7ce6)
                #8  0x00005649b140eb9b _ZN11CGUIManager11TickObjectsEv (/nix/store/l15i018a2bx93dd1rln5g46qpn6xi0ms-0ad-0.28.0/bin/0ad + 0x868b9b)
                #9  0x00005649b0c9d558 _ZL5FramePN2RL9InterfaceEiPN3DAP9InterfaceE (/nix/store/l15i018a2bx93dd1rln5g46qpn6xi0ms-0ad-0.28.0/bin/0ad + 0xf7558)
                #10 0x00005649b0ca4408 _ZL14RunGameOrAtlasSt4spanIKPKcLm18446744073709551615EE (/nix/store/l15i018a2bx93dd1rln5g46qpn6xi0ms-0ad-0.28.0/bin/0ad + 0xfe408)
                #11 0x00005649b0c93b18 main (/nix/store/l15i018a2bx93dd1rln5g46qpn6xi0ms-0ad-0.28.0/bin/0ad + 0xedb18)
                #12 0x00007f87e61a8285 __libc_start_call_main (libc.so.6 + 0x2b285)
                #13 0x00007f87e61a8338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                #14 0x00005649b0c9c125 _start (/nix/store/l15i018a2bx93dd1rln5g46qpn6xi0ms-0ad-0.28.0/bin/0ad + 0xf6125)
```
