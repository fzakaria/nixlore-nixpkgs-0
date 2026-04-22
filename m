From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nodejs
Date: Wed, 22 Apr 2026 14:23:01 +0000
Message-ID: <512391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512391
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

building locally from latest staging branch, apparently https://github.com/NixOS/nixpkgs/pull/510554 did not fix this build failure?

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/6nn8kgsm0nsr538pg79c66ily3z6wp34-nodejs-slim-24.15.0.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/5xzk5xrpdl2xqjgy8kb8a3fi3yr9rz4h-nodejs-slim-24.15.0-npm
         /nix/store/g5fphjsx94dpdalgbbmfj5h9k24r933y-nodejs-slim-24.15.0
         /nix/store/jrx5xy7mabq79b3jd8jisjdva5w6qj1z-nodejs-slim-24.15.0-dev
         /nix/store/lhgdvfmzym6xk1806bms23cj9m3x97kp-nodejs-slim-24.15.0-libv8
         /nix/store/wrrv45rqlc9qrfykrg66j2v1gb20sirj-nodejs-slim-24.15.0-corepack
       Last 1000 log lines:
       >   ...
       > ok 4625 module-hooks/test-module-hooks-resolve-load-import-inline-typescript
       >   ---
       >   duration_ms: 631.85900
       >   ...
       > ok 4626 module-hooks/test-module-hooks-resolve-load-import-inline-typescript-override
       >   ---
       >   duration_ms: 631.75900
       >   ...
       > ok 4627 module-hooks/test-module-hooks-resolve-load-require-inline-typescript
       >   ---
       >   duration_ms: 631.66500
       >   ...
       > ok 4628 module-hooks/test-module-hooks-resolve-load-require-inline-typescript-override
       >   ---
       >   duration_ms: 625.46100
       >   ...
       > ok 4629 module-hooks/test-module-hooks-load-async-and-sync
       >   ---
       >   duration_ms: 913.12600
       >   ...
       > ok 4630 sea/test-single-executable-blob-config
       >   ---
       >   duration_ms: 210.43800
       >   ...
       > ok 4631 wasi/test-wasi-exitcode
       >   ---
       >   duration_ms: 720.64500
       >   ...
       > ok 4632 wasi/test-wasi-symlinks
       >   ---
       >   duration_ms: 618.77700
       >   ...
       > ok 4633 sea/test-single-executable-blob-config-errors
       >   ---
       >   duration_ms: 327.39400
       >   ...
       > ok 4634 wasi/test-wasi-io
       >   ---
       >   duration_ms: 920.37700
       >   ...
       > ok 4635 pummel/test-array-hash-collision
       >   ---
       >   duration_ms: 407.37600
       >   ...
       > ok 4636 module-hooks/test-module-hooks-preload
       >   ---
       >   duration_ms: 1617.04300
       >   ...
       > ok 4637 pummel/test-blob-slice-with-large-size
       >   ---
       >   duration_ms: 2410.73000
       >   ...
       > ok 4638 pummel/test-buffer-large-size-buffer-alloc
       >   ---
       >   duration_ms: 2311.14300
       >   ...
       > ok 4639 wasi/test-wasi-poll
       >   ---
       >   duration_ms: 6434.99500
       >   ...
       > ok 4640 pummel/test-buffer-large-size-buffer-alloc-unsafe
       >   ---
       >   duration_ms: 2310.48400
       >   ...
       > ok 4641 pummel/test-buffer-large-size-buffer-alloc-unsafe-slow
       >   ---
       >   duration_ms: 2310.38300
       >   ...
       > ok 4642 pummel/test-buffer-large-size-buffer-write
       >   ---
       >   duration_ms: 87.42400
       >   ...
       > ok 4643 pummel/test-buffer-large-size-slowbuffer
       >   ---
       >   duration_ms: 2310.40200
       >   ...
       > ok 4644 pummel/test-child-process-spawn-loop
       >   ---
       >   duration_ms: 1209.14100
       >   ...
       > ok 4645 pummel/test-crypto-dh-hash
       >   ---
       >   duration_ms: 168.60300
       >   ...
       > ok 4646 pummel/test-crypto-dh-keys
       >   ---
       >   duration_ms: 507.74800
       >   ...
       > ok 4647 pummel/test-crypto-pqc-sign-verify-slh-dsa
       >   ---
       >   duration_ms: 11524.37900
       >   ...
       > ok 4648 pummel/test-dh-regr
       >   ---
       >   duration_ms: 26545.02400
       >   ...
       > ok 4649 pummel/test-fs-largefile
       >   ---
       >   duration_ms: 70.50800
       >   ...
       > ok 4650 pummel/test-fs-read-file-sync-utf8-memory
       >   ---
       >   duration_ms: 1308.87800
       >   ...
       > ok 4651 pummel/test-fs-readfile-tostring-fail
       >   ---
       >   duration_ms: 1809.50100
       >   ...
       > ok 4652 pummel/test-heapdump-dns
       >   ---
       >   duration_ms: 2010.04700
       >   ...
       > ok 4653 pummel/test-heapdump-env
       >   ---
       >   duration_ms: 808.13600
       >   ...
       > ok 4654 pummel/test-heapdump-fs-promise
       >   ---
       >   duration_ms: 1409.10200
       >   ...
       > ok 4655 pummel/test-heapdump-http2
       >   ---
       >   duration_ms: 2610.92900
       >   ...
       > ok 4656 pummel/test-heapdump-inspector
       >   ---
       >   duration_ms: 1308.65000
       >   ...
       > ok 4657 pummel/test-heapdump-shadow-realm
       >   ---
       >   duration_ms: 3312.30300
       >   ...
       > ok 4658 pummel/test-heapdump-tls
       >   ---
       >   duration_ms: 1408.90100
       >   ...
       > ok 4659 pummel/test-heapdump-urlpattern
       >   ---
       >   duration_ms: 1308.87300
       >   ...
       > ok 4660 pummel/test-heapdump-vm-script
       >   ---
       >   duration_ms: 808.05600
       >   ...
       > ok 4661 pummel/test-heapdump-worker
       >   ---
       >   duration_ms: 1309.08700
       >   ...
       > ok 4662 pummel/test-heapdump-zlib
       >   ---
       >   duration_ms: 1909.63000
       >   ...
       > ok 4663 pummel/test-heapdump-zstd
       >   ---
       >   duration_ms: 1809.75900
       >   ...
       > ok 4664 pummel/test-heapsnapshot-near-heap-limit
       >   ---
       >   duration_ms: 4713.40900
       >   ...
       > ok 4665 pummel/test-heapsnapshot-near-heap-limit-big
       >   ---
       >   duration_ms: 5514.93200
       >   ...
       > ok 4666 pummel/test-heapsnapshot-near-heap-limit-bounded
       >   ---
       >   duration_ms: 2410.59900
       >   ...
       > ok 4667 pummel/test-heapsnapshot-near-heap-limit-by-api
       >   ---
       >   duration_ms: 6816.45600
       >   ...
       > ok 4668 pummel/test-http-many-keep-alive-connections
       >   ---
       >   duration_ms: 1609.01700
       >   ...
       > ok 4669 pummel/test-http-upload-timeout
       >   ---
       >   duration_ms: 3311.71000
       >   ...
       > ok 4670 pummel/test-https-large-response
       >   ---
       >   duration_ms: 261.70700
       >   ...
       > ok 4671 pummel/test-https-no-reader
       >   ---
       >   duration_ms: 2310.45400
       >   ...
       > ok 4672 pummel/test-keep-alive # skip test requires `wrk` to be installed first
       >   ---
       >   duration_ms: 70.48300
       >   ...
       > ok 4673 pummel/test-net-many-clients
       >   ---
       >   duration_ms: 210.13600
       >   ...
       > ok 4674 pummel/test-net-pause
       >   ---
       >   duration_ms: 2210.30400
       >   ...
       > ok 4675 pummel/test-net-pingpong
       >   ---
       >   duration_ms: 408.04200
       >   ...
       > ok 4676 pummel/test-net-pingpong-delay
       >   ---
       >   duration_ms: 407.85600
       >   ...
       > ok 4677 pummel/test-net-timeout
       >   ---
       >   duration_ms: 3712.20000
       >   ...
       > ok 4678 pummel/test-net-timeout2
       >   ---
       >   duration_ms: 5214.57000
       >   ...
       > ok 4679 pummel/test-net-write-callbacks
       >   ---
       >   duration_ms: 1208.58800
       >   ...
       > ok 4680 pummel/test-next-tick-infinite-calls
       >   ---
       >   duration_ms: 6916.98800
       >   ...
       > ok 4681 pummel/test-process-cpuUsage
       >   ---
       >   duration_ms: 708.30300
       >   ...
       > ok 4682 pummel/test-process-hrtime
       >   ---
       >   duration_ms: 2210.11100
       >   ...
       > ok 4683 pummel/test-regress-GH-892
       >   ---
       >   duration_ms: 407.87000
       >   ...
       > ok 4684 pummel/test-repl-paste-big-data
       >   ---
       >   duration_ms: 708.88300
       >   ...
       > ok 4685 pummel/test-stream-pipe-multi
       >   ---
       >   duration_ms: 811.00900
       >   ...
       > ok 4686 pummel/test-string-decoder-large-buffer
       >   ---
       >   duration_ms: 70.59200
       >   ...
       > ok 4687 pummel/test-structuredclone-jstransferable
       >   ---
       >   duration_ms: 708.09700
       >   ...
       > ok 4688 pummel/test-timers
       >   ---
       >   duration_ms: 3211.92800
       >   ...
       > ok 4689 pummel/test-tls-server-large-request
       >   ---
       >   duration_ms: 210.23700
       >   ...
       > ok 4690 pummel/test-tls-throttle
       >   ---
       >   duration_ms: 210.44700
       >   ...
       > ok 4691 pummel/test-vm-memleak
       >   ---
       >   duration_ms: 5615.05800
       >   ...
       > ok 4692 pummel/test-vm-race
       >   ---
       >   duration_ms: 5214.14500
       >   ...
       > ok 4693 pummel/test-watch-file
       >   ---
       >   duration_ms: 5214.57000
       >   ...
       > ok 4694 pummel/test-webcrypto-derivebits-pbkdf2
       >   ---
       >   duration_ms: 4613.19400
       >   ...
       > ok 4695 pummel/test-worker-take-heapsnapshot
       >   ---
       >   duration_ms: 707.80400
       >   ...
       > ok 4696 wasm-allocation/test-wasm-allocation
       >   ---
       >   duration_ms: 76.31200
       >   ...
       > ok 4697 abort/test-abort-backtrace
       >   ---
       >   duration_ms: 267.89700
       >   ...
       > ok 4698 abort/test-abort-fatal-error
       >   ---
       >   duration_ms: 332.56800
       >   ...
       > ok 4699 abort/test-abort-uncaught-exception
       >   ---
       >   duration_ms: 332.62300
       >   ...
       > ok 4700 abort/test-addon-register-signal-handler # skip binding not built yet
       >   ---
       >   duration_ms: 75.80700
       >   ...
       > ok 4701 abort/test-addon-uv-handle-leak # skip binding not built yet
       >   ---
       >   duration_ms: 76.12300
       >   ...
       > ok 4702 abort/test-http-parser-consume
       >   ---
       >   duration_ms: 332.61800
       >   ...
       > ok 4703 abort/test-process-abort-exitcode
       >   ---
       >   duration_ms: 267.98500
       >   ...
       > ok 4704 abort/test-signal-handler
       >   ---
       >   duration_ms: 268.14000
       >   ...
       > ok 4705 abort/test-worker-abort-uncaught-exception
       >   ---
       >   duration_ms: 413.50900
       >   ...
       > ok 4706 abort/test-zlib-invalid-internals-usage
       >   ---
       >   duration_ms: 267.49900
       >   ...
       > ok 4707 sequential/test-async-wrap-getasyncid
       >   ---
       >   duration_ms: 326.72400
       >   ...
       > ok 4708 sequential/test-buffer-creation-regression
       >   ---
       >   duration_ms: 70.34600
       >   ...
       > ok 4709 sequential/test-child-process-emfile
       >   ---
       >   duration_ms: 168.70400
       >   ...
       > ok 4710 sequential/test-child-process-execsync
       >   ---
       >   duration_ms: 707.98900
       >   ...
       > ok 4711 sequential/test-child-process-exit
       >   ---
       >   duration_ms: 407.64200
       >   ...
       > ok 4712 sequential/test-child-process-pass-fd
       >   ---
       >   duration_ms: 609.04200
       >   ...
       > ok 4713 sequential/test-cli-syntax-bad
       >   ---
       >   duration_ms: 507.34900
       >   ...
       > ok 4714 sequential/test-cli-syntax-file-not-found
       >   ---
       >   duration_ms: 135.34000
       >   ...
       > ok 4715 sequential/test-cli-syntax-good
       >   ---
       >   duration_ms: 168.36600
       >   ...
       > ok 4716 sequential/test-cli-syntax-require
       >   ---
       >   duration_ms: 326.46600
       >   ...
       > ok 4717 sequential/test-cluster-inspect-brk
       >   ---
       >   duration_ms: 135.32300
       >   ...
       > ok 4718 sequential/test-cluster-net-listen-ipv6only-none
       >   ---
       >   duration_ms: 168.53600
       >   ...
       > ok 4719 sequential/test-cluster-net-listen-ipv6only-rr
       >   ---
       >   duration_ms: 168.32200
       >   ...
       > ok 4720 sequential/test-cluster-port-reuse-between-workers
       >   ---
       >   duration_ms: 261.76400
       >   ...
       > ok 4721 sequential/test-cluster-send-handle-large-payload
       >   ---
       >   duration_ms: 168.47600
       >   ...
       > ok 4722 sequential/test-cpu-prof-default
       >   ---
       >   duration_ms: 1509.13900
       >   ...
       > ok 4723 sequential/test-cpu-prof-dir-absolute
       >   ---
       >   duration_ms: 1609.44000
       >   ...
       > ok 4724 sequential/test-cpu-prof-dir-and-name
       >   ---
       >   duration_ms: 1609.08900
       >   ...
       > ok 4725 sequential/test-cpu-prof-dir-relative
       >   ---
       >   duration_ms: 1610.85700
       >   ...
       > ok 4726 sequential/test-cpu-prof-drained
       >   ---
       >   duration_ms: 1611.82500
       >   ...
       > ok 4727 sequential/test-cpu-prof-exit
       >   ---
       >   duration_ms: 327.85700
       >   ...
       > ok 4728 sequential/test-cpu-prof-invalid-options
       >   ---
       >   duration_ms: 169.48600
       >   ...
       > ok 4729 sequential/test-cpu-prof-kill
       >   ---
       >   duration_ms: 327.88300
       >   ...
       > ok 4730 sequential/test-cpu-prof-name
       >   ---
       >   duration_ms: 3012.13000
       >   ...
       > ok 4731 sequential/test-cpu-prof-worker-argv
       >   ---
       >   duration_ms: 1609.18700
       >   ...
       > ok 4732 sequential/test-crypto-timing-safe-equal
       >   ---
       >   duration_ms: 70.58300
       >   ...
       > ok 4733 sequential/test-crypto-timing-safe-equal-fast
       >   ---
       >   duration_ms: 108.31500
       >   ...
       > ok 4734 sequential/test-debug-prompt
       >   ---
       >   duration_ms: 607.28100
       >   ...
       > ok 4735 sequential/test-debugger-custom-port
       >   ---
       >   duration_ms: 607.93200
       >   ...
       > ok 4736 sequential/test-debugger-debug-brk
       >   ---
       >   duration_ms: 108.78700
       >   ...
       > ok 4737 sequential/test-debugger-invalid-args
       >   ---
       >   duration_ms: 5314.98700
       >   ...
       > ok 4738 sequential/test-debugger-launch
       >   ---
       >   duration_ms: 607.96200
       >   ...
       > ok 4739 sequential/test-debugger-pid
       >   ---
       >   duration_ms: 407.28000
       >   ...
       > ok 4740 sequential/test-deprecation-flags
       >   ---
       >   duration_ms: 168.68700
       >   ...
       > ok 4741 sequential/test-dgram-bind-shared-ports
       >   ---
       >   duration_ms: 261.67900
       >   ...
       > ok 4742 sequential/test-dgram-implicit-bind-failure
       >   ---
       >   duration_ms: 70.40800
       >   ...
       > ok 4743 sequential/test-dgram-pingpong
       >   ---
       >   duration_ms: 87.31800
       >   ...
       > ok 4744 sequential/test-diagnostic-dir-cpu-prof
       >   ---
       >   duration_ms: 3011.21300
       >   ...
       > ok 4745 sequential/test-diagnostic-dir-heap-prof
       >   ---
       >   duration_ms: 1509.01300
       >   ...
       > ok 4746 sequential/test-error-serdes
       >   ---
       >   duration_ms: 87.22400
       >   ...
       > ok 4747 sequential/test-fs-opendir-recursive
       >   ---
       >   duration_ms: 209.79400
       >   ...
       > ok 4748 sequential/test-fs-readdir-recursive
       >   ---
       >   duration_ms: 135.70800
       >   ...
       > ok 4749 sequential/test-fs-stat-sync-overflow
       >   ---
       >   duration_ms: 209.84300
       >   ...
       > ok 4750 sequential/test-gc-http-client
       >   ---
       >   duration_ms: 807.94600
       >   ...
       > ok 4751 sequential/test-gc-http-client-onerror
       >   ---
       >   duration_ms: 808.26700
       >   ...
       > ok 4752 sequential/test-gc-http-client-timeout
       >   ---
       >   duration_ms: 607.91800
       >   ...
       > ok 4753 sequential/test-get-heapsnapshot-options
       >   ---
       >   duration_ms: 1509.09500
       >   ...
       > ok 4754 sequential/test-heapdump
       >   ---
       >   duration_ms: 708.07700
       >   ...
       > ok 4755 sequential/test-heapdump-flag
       >   ---
       >   duration_ms: 607.72000
       >   ...
       > ok 4756 sequential/test-heapdump-flag-custom-dir
       >   ---
       >   duration_ms: 607.52300
       >   ...
       > ok 4757 sequential/test-http-econnrefused
       >   ---
       >   duration_ms: 108.89700
       >   ...
       > ok 4758 sequential/test-http-keep-alive-large-write
       >   ---
       >   duration_ms: 108.62300
       >   ...
       > ok 4759 sequential/test-http-keepalive-maxsockets
       >   ---
       >   duration_ms: 407.43800
       >   ...
       > ok 4760 sequential/test-http-regr-gh-2928
       >   ---
       >   duration_ms: 108.55700
       >   ...
       > ok 4761 sequential/test-http-server-keep-alive-timeout-slow-client-headers
       >   ---
       >   duration_ms: 1908.83500
       >   ...
       > ok 4762 sequential/test-http-server-keep-alive-timeout-slow-server
       >   ---
       >   duration_ms: 708.55300
       >   ...
       > ok 4763 sequential/test-http2-max-session-memory
       >   ---
       >   duration_ms: 108.67100
       >   ...
       > ok 4764 sequential/test-http2-ping-flood
       >   ---
       >   duration_ms: 135.31000
       >   ...
       > ok 4765 sequential/test-http2-settings-flood
       >   ---
       >   duration_ms: 135.48400
       >   ...
       > ok 4766 sequential/test-http2-timeout-large-write
       >   ---
       >   duration_ms: 2811.04500
       >   ...
       > ok 4767 sequential/test-http2-timeout-large-write-file
       >   ---
       >   duration_ms: 2811.45300
       >   ...
       > ok 4768 sequential/test-https-connect-localport
       >   ---
       >   duration_ms: 6216.15100
       >   ...
       > ok 4769 sequential/test-https-server-keep-alive-timeout
       >   ---
       >   duration_ms: 1809.94600
       >   ...
       > ok 4770 sequential/test-init
       >   ---
       >   duration_ms: 169.19000
       >   ...
       > ok 4771 sequential/test-inspector-network-resource
       >   ---
       >   duration_ms: 1610.35400
       >   ...
       > ok 4772 sequential/test-inspector-open-dispose
       >   ---
       >   duration_ms: 169.38900
       >   ...
       > ok 4773 sequential/test-inspector-port-cluster
       >   ---
       >   duration_ms: 509.01500
       >   ...
       > ok 4774 sequential/test-module-loading
       >   ---
       >   duration_ms: 110.17100
       >   ...
       > ok 4775 sequential/test-net-GH-5504
       >   ---
       >   duration_ms: 263.25800
       >   ...
       > ok 4776 sequential/test-net-better-error-messages-port
       >   ---
       >   duration_ms: 88.38800
       >   ...
       > ok 4777 sequential/test-net-connect-econnrefused
       >   ---
       >   duration_ms: 169.49900
       >   ...
       > ok 4778 sequential/test-net-connect-handle-econnrefused
       >   ---
       >   duration_ms: 88.44300
       >   ...
       > ok 4779 sequential/test-net-connect-local-error
       >   ---
       >   duration_ms: 88.38200
       >   ...
       > ok 4780 sequential/test-net-listen-shared-ports
       >   ---
       >   duration_ms: 262.95700
       >   ...
       > ok 4781 sequential/test-net-localport
       >   ---
       >   duration_ms: 70.23500
       >   ...
       > ok 4782 sequential/test-net-reconnect-error
       >   ---
       >   duration_ms: 87.27700
       >   ...
       > ok 4783 sequential/test-net-response-size
       >   ---
       >   duration_ms: 1309.09500
       >   ...
       > ok 4784 sequential/test-net-server-address
       >   ---
       >   duration_ms: 87.47200
       >   ...
       > ok 4785 sequential/test-net-server-bind
       >   ---
       >   duration_ms: 210.04800
       >   ...
       > ok 4786 sequential/test-net-server-listen-ipv6-link-local
       >   ---
       >   duration_ms: 87.32500
       >   ...
       > ok 4787 sequential/test-next-tick-error-spin
       >   ---
       >   duration_ms: 135.20300
       >   ...
       > ok 4788 sequential/test-perf-hooks
       >   ---
       >   duration_ms: 1208.76500
       >   ...
       > ok 4789 sequential/test-performance-eventloopdelay
       >   ---
       >   duration_ms: 7217.92900
       >   ...
       > ok 4790 sequential/test-pipe
       >   ---
       >   duration_ms: 4313.86000
       >   ...
       > ok 4791 sequential/test-process-title
       >   ---
       >   duration_ms: 135.34000
       >   ...
       > ok 4792 sequential/test-process-warnings
       >   ---
       >   duration_ms: 135.43800
       >   ...
       > ok 4793 sequential/test-repl-timeout-throw
       >   ---
       >   duration_ms: 326.94800
       >   ...
       > ok 4794 sequential/test-require-cache-without-stat
       >   ---
       >   duration_ms: 87.75800
       >   ...
       > ok 4795 sequential/test-resolution-inspect-brk
       >   ---
       >   duration_ms: 108.74700
       >   ...
       > ok 4796 sequential/test-stream2-fs
       >   ---
       >   duration_ms: 87.61100
       >   ...
       > ok 4797 sequential/test-stream2-stderr-sync
       >   ---
       >   duration_ms: 168.55800
       >   ...
       > ok 4798 sequential/test-timers-block-eventloop
       >   ---
       >   duration_ms: 108.68300
       >   ...
       > ok 4799 sequential/test-timers-set-interval-excludes-callback-duration
       >   ---
       >   duration_ms: 507.93500
       >   ...
       > ok 4800 sequential/test-tls-connect
       >   ---
       >   duration_ms: 87.69800
       >   ...
       > ok 4801 sequential/test-tls-lookup
       >   ---
       >   duration_ms: 87.59900
       >   ...
       > ok 4802 sequential/test-tls-psk-client # skip missing openssl cli
       >   ---
       >   duration_ms: 87.62700
       >   ...
       > ok 4803 sequential/test-tls-session-timeout # skip node compiled without OpenSSL CLI.
       >   ---
       >   duration_ms: 87.52400
       >   ...
       > ok 4804 sequential/test-util-debug
       >   ---
       >   duration_ms: 326.83600
       >   ...
       > ok 4805 sequential/test-vm-break-on-sigint
       >   ---
       >   duration_ms: 261.84500
       >   ...
       > ok 4806 sequential/test-vm-timeout-escape-promise-module-2
       >   ---
       >   duration_ms: 87.30500
       >   ...
       > ok 4807 sequential/test-vm-timeout-rethrow
       >   ---
       >   duration_ms: 135.47700
       >   ...
       > ok 4808 sequential/test-watch-mode-restart-esm-loading-error
       >   ---
       >   duration_ms: 808.03700
       >   ...
       > ok 4809 sequential/test-watch-mode-watch-flags
       >   ---
       >   duration_ms: 326.60500
       >   ...
       > ok 4810 sequential/test-without-async-context-frame
       >   ---
       >   duration_ms: 1208.34900
       >   ...
       > ok 4811 sequential/test-worker-eventlooputil
       >   ---
       >   duration_ms: 261.82500
       >   ...
       > ok 4812 sequential/test-worker-fshandles-error-on-termination
       >   ---
       >   duration_ms: 507.85500
       >   ...
       > ok 4813 sequential/test-worker-fshandles-open-close-on-termination
       >   ---
       >   duration_ms: 507.98500
       >   ...
       > ok 4814 sequential/test-worker-heapsnapshot-options
       >   ---
       >   duration_ms: 1108.33800
       >   ...
       > ok 4815 sequential/test-worker-prof
       >   ---
       >   duration_ms: 1508.91500
       >   ...
       > ok 4816 sequential/test-write-heapsnapshot-options
       >   ---
       >   duration_ms: 1508.94500
       >   ...
       > ok 4817 sequential/test-zlib-crc32-fast-api
       >   ---
       >   duration_ms: 108.71600
       >   ...
       > ok 4818 known_issues/test-cli-print-var-crypto
       >   ---
       >   duration_ms: 210.10300
       >   ...
       > ok 4819 known_issues/test-cwd-enoent-file
       >   ---
       >   duration_ms: 135.44700
       >   ...
       > ok 4820 known_issues/test-dgram-bind-shared-ports-after-port-0
       >   ---
       >   duration_ms: 210.11100
       >   ...
       > ok 4821 known_issues/test-fs-cp-async-buffer
       >   ---
       >   duration_ms: 70.26500
       >   ...
       > ok 4822 known_issues/test-fs-cp-filter
       >   ---
       >   duration_ms: 70.48900
       >   ...
       > ok 4823 known_issues/test-fs-cp-non-utf8
       >   ---
       >   duration_ms: 70.25400
       >   ...
       > ok 4824 known_issues/test-fs-readdir-promise-recursive-with-buffer
       >   ---
       >   duration_ms: 70.45200
       >   ...
       > ok 4825 known_issues/test-fs-readdir-recursive-with-buffer
       >   ---
       >   duration_ms: 70.36300
       >   ...
       > ok 4826 known_issues/test-fs-readdir-sync-recursive-with-buffer
       >   ---
       >   duration_ms: 70.06600
       >   ...
       > ok 4827 known_issues/test-fs-writeFileSync-invalid-windows
       >   ---
       >   duration_ms: 70.19600
       >   ...
       > ok 4828 known_issues/test-http-clientrequest-end-contentlength
       >   ---
       >   duration_ms: 108.59500
       >   ...
       > ok 4829 known_issues/test-http-clientrequest-end-empty-response-body
       >   ---
       >   duration_ms: 108.65400
       >   ...
       > ok 4830 known_issues/test-http-clientrequest-write-chunked
       >   ---
       >   duration_ms: 87.48300
       >   ...
       > ok 4831 known_issues/test-http-path-contains-unicode
       >   ---
       >   duration_ms: 70.37900
       >   ...
       > ok 4832 known_issues/test-inspector-cluster-port-clash
       >   ---
       >   duration_ms: 168.76900
       >   ...
       > ok 4833 known_issues/test-inspector-instrumentation-breakpoint
       >   ---
       >   duration_ms: 15328.25100
       >   ...
       > ok 4834 known_issues/test-repl-require-context
       >   ---
       >   duration_ms: 135.45500
       >   ...
       > ok 4835 known_issues/test-stdin-is-always-net.socket
       >   ---
       >   duration_ms: 168.66200
       >   ...
       > ok 4836 known_issues/test-stream-writable-sync-error
       >   ---
       >   duration_ms: 70.49400
       >   ...
       > ok 4837 known_issues/test-url-parse-conformance
       >   ---
       >   duration_ms: 108.94800
       >   ...
       > ok 4838 known_issues/test-vm-function-declaration-uses-define
       >   ---
       >   duration_ms: 70.62500
       >   ...
       > ok 4839 known_issues/test-vm-timeout-escape-nexttick
       >   ---
       >   duration_ms: 808.59900
       >   ...
       > ok 4840 wpt/test-abort
       >   ---
       >   duration_ms: 2210.28700
       >   ...
       > ok 4841 wpt/test-atob
       >   ---
       >   duration_ms: 168.38900
       >   ...
       > ok 4842 wpt/test-blob
       >   ---
       >   duration_ms: 262.12800
       >   ...
       > ok 4843 wpt/test-broadcastchannel
       >   ---
       >   duration_ms: 168.53400
       >   ...
       > ok 4844 wpt/test-compression
       >   ---
       >   duration_ms: 808.61700
       >   ...
       > ok 4845 wpt/test-console
       >   ---
       >   duration_ms: 262.00800
       >   ...
       > ok 4846 wpt/test-encoding
       >   ---
       >   duration_ms: 408.83800
       >   ...
       > ok 4847 wpt/test-events
       >   ---
       >   duration_ms: 168.56100
       >   ...
       > ok 4848 wpt/test-file
       >   ---
       >   duration_ms: 135.08200
       >   ...
       > ok 4849 wpt/test-hr-time
       >   ---
       >   duration_ms: 2209.85700
       >   ...
       > ok 4850 wpt/test-microtask-queuing
       >   ---
       >   duration_ms: 135.07400
       >   ...
       > ok 4851 wpt/test-performance-timeline
       >   ---
       >   duration_ms: 2310.31700
       >   ...
       > ok 4852 wpt/test-resource-timing
       >   ---
       >   duration_ms: 326.48600
       >   ...
       > ok 4853 wpt/test-streams
       >   ---
       >   duration_ms: 1509.42600
       >   ...
       > ok 4854 wpt/test-structured-clone
       >   ---
       >   duration_ms: 168.33900
       >   ...
       > ok 4855 wpt/test-timers
       >   ---
       >   duration_ms: 507.57600
       >   ...
       > ok 4856 wpt/test-url # skip Different versions of Ada affect the WPT tests
       >   ---
       >   duration_ms: 70.13700
       >   ...
       > ok 4857 wpt/test-urlpattern
       >   ---
       >   duration_ms: 209.87400
       >   ...
       > ok 4858 wpt/test-wasm-webapi
       >   ---
       >   duration_ms: 210.06100
       >   ...
       > ok 4859 wpt/test-web-locks
       >   ---
       >   duration_ms: 1008.22200
       >   ...
       > ok 4860 wpt/test-webcrypto
       >   ---
       >   duration_ms: 10029.55000
       >   ...
       > ok 4861 wpt/test-webstorage
       >   ---
       >   duration_ms: 2511.03100
       >   ...
       >
       > Failed tests:
       > out/Release/node /build/node-v24.15.0/test/parallel/test-tls-alert-handling.js
       > out/Release/node /build/node-v24.15.0/test/parallel/test-tls-junk-server.js
       > make: *** [Makefile:596: test-ci-js] Error 1
       For full logs, run:
         nix log /nix/store/6nn8kgsm0nsr538pg79c66ily3z6wp34-nodejs-slim-24.15.0.drv
error: Cannot build '/nix/store/3q9ap7ablw618sx3yda7lsi4v2n0ml1j-nodejs-24.15.0-source.drv'.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.167.4-microsoft-standard-WSL2`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.6`
 - nixpkgs: `not found`

### Notify maintainers

@MarcelCoding @NixOS/node 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512391
