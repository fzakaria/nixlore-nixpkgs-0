From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] free5gc: init; linuxKernel.packages.linux_6_6.gtp5g: init at 0.10.2
Date: Sat, 02 May 2026 00:00:24 +0000
Message-ID: <513782.c4362213046@nixpkgs.nixlore.dev>
In-Reply-To: <513782@nixpkgs.nixlore.dev>
References: <513782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513782#issuecomment-4362213046
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513782`
Commit: [`1f39597a2c8bec6b140e8db6b90a9817ab641f92`](https://github.com/NixOS/nixpkgs/commit/1f39597a2c8bec6b140e8db6b90a9817ab641f92) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1f39597a2c8bec6b140e8db6b90a9817ab641f92..pull/513782/head))
Merge: [`a2ac83a10fe90f3835f0da07bbb8784366d0fae3`](https://github.com/NixOS/nixpkgs/commit/a2ac83a10fe90f3835f0da07bbb8784366d0fae3)

Logs: https://github.com/felbinger/nixpkgs-review-gha/actions/runs/25237193874

---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- free5gc-amf
- free5gc-ausf
- free5gc-bsf
- free5gc-chf
- free5gc-n3iwf
- free5gc-nef
- free5gc-nrf
- free5gc-nssf
- free5gc-pcf
- free5gc-smf
- free5gc-tngf
- free5gc-udm
- free5gc-udr
- free5gc-upf

---
### `aarch64-linux`

  :white_check_mark: 14 packages built:

- free5gc-amf
- free5gc-ausf
- free5gc-bsf
- free5gc-chf
- free5gc-n3iwf
- free5gc-nef
- free5gc-nrf
- free5gc-nssf
- free5gc-pcf
- free5gc-smf
- free5gc-tngf
- free5gc-udm
- free5gc-udr
- free5gc-upf

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- free5gc-amf
- free5gc-bsf
- free5gc-n3iwf
- free5gc-smf
- free5gc-tngf

  :white_check_mark: 9 packages built:

- free5gc-ausf
- free5gc-chf
- free5gc-nef
- free5gc-nrf
- free5gc-nssf
- free5gc-pcf
- free5gc-udm
- free5gc-udr
- free5gc-upf

---

Error logs: `x86_64-darwin`

free5gc-amf
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/qj3xlacfiijg5bh9j0c2i0l2ygjj953m-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./cmd
# github.com/free5gc/sctp
vendor/github.com/free5gc/sctp/sctp.go:504:18: assignment mismatch: 4 variables but c.SCTPRead returns 3 values
vendor/github.com/free5gc/sctp/sctp.go:845:21: assignment mismatch: 4 variables but c.conn.SCTPRead returns 3 values
vendor/github.com/free5gc/sctp/sctp.go:913:67: too many arguments in call to listenSCTPExtConfig
	have (string, *SCTPAddr, InitMsg, *RtoInfo, *AssocInfo, int, func(network string, address string, c syscall.RawConn) error)
	want (string, *SCTPAddr, InitMsg, func(network string, address string, c syscall.RawConn) error)
vendor/github.com/free5gc/sctp/sctp.go:923:3: too many arguments in call to dialSCTPExtConfig
	have (string, *SCTPAddr, *SCTPAddr, InitMsg, *RtoInfo, *AssocInfo, int, func(network string, address string, c syscall.RawConn) error)
	want (string, *SCTPAddr, *SCTPAddr, InitMsg, func(network string, address string, c syscall.RawConn) error)</pre>

free5gc-bsf
<pre>
[GIN-debug] GET    /nbsf-management/v1/      --&gt; github.com/free5gc/bsf/internal/sbi.getManagementRoutes.func1 (3 handlers)
[GIN-debug] POST   /nbsf-management/v1/pcfBindings --&gt; github.com/free5gc/bsf/internal/sbi/processor.CreatePCFBinding (3 handlers)
[GIN-debug] GET    /nbsf-management/v1/pcfBindings --&gt; github.com/free5gc/bsf/internal/sbi/processor.GetPCFBindings (3 handlers)
[GIN-debug] GET    /nbsf-management/v1/pcfBindings/:bindingId --&gt; github.com/free5gc/bsf/internal/sbi/processor.GetIndPCFBinding (3 handlers)
[GIN-debug] PATCH  /nbsf-management/v1/pcfBindings/:bindingId --&gt; github.com/free5gc/bsf/internal/sbi/processor.UpdateIndPCFBinding (3 handlers)
[GIN-debug] DELETE /nbsf-management/v1/pcfBindings/:bindingId --&gt; github.com/free5gc/bsf/internal/sbi/processor.DeleteIndPCFBinding (3 handlers)
[GIN-debug] POST   /nbsf-management/v1/pcf-ue-bindings --&gt; github.com/free5gc/bsf/internal/sbi/processor.CreatePCFforUEBinding (3 handlers)
[GIN-debug] GET    /nbsf-management/v1/pcf-ue-bindings --&gt; github.com/free5gc/bsf/internal/sbi/processor.GetPCFForUeBindings (3 handlers)
[GIN-debug] PATCH  /nbsf-management/v1/pcf-ue-bindings/:bindingId --&gt; github.com/free5gc/bsf/internal/sbi/processor.UpdateIndPCFforUEBinding (3 handlers)
[GIN-debug] DELETE /nbsf-management/v1/pcf-ue-bindings/:bindingId --&gt; github.com/free5gc/bsf/internal/sbi/processor.DeleteIndPCFforUEBinding (3 handlers)
[GIN-debug] POST   /nbsf-management/v1/pcf-mbs-bindings --&gt; github.com/free5gc/bsf/internal/sbi/processor.CreatePCFMbsBinding (3 handlers)
[GIN-debug] GET    /nbsf-management/v1/pcf-mbs-bindings --&gt; github.com/free5gc/bsf/internal/sbi/processor.GetPCFMbsBinding (3 handlers)
[GIN-debug] PATCH  /nbsf-management/v1/pcf-mbs-bindings/:bindingId --&gt; github.com/free5gc/bsf/internal/sbi/processor.ModifyIndPCFMbsBinding (3 handlers)
[GIN-debug] DELETE /nbsf-management/v1/pcf-mbs-bindings/:bindingId --&gt; github.com/free5gc/bsf/internal/sbi/processor.DeleteIndPCFMbsBinding (3 handlers)
[GIN-debug] POST   /nbsf-management/v1/subscriptions --&gt; github.com/free5gc/bsf/internal/sbi/processor.CreateIndividualSubcription (3 handlers)
[GIN-debug] PUT    /nbsf-management/v1/subscriptions/:subId --&gt; github.com/free5gc/bsf/internal/sbi/processor.ReplaceIndividualSubcription (3 handlers)
[GIN-debug] DELETE /nbsf-management/v1/subscriptions/:subId --&gt; github.com/free5gc/bsf/internal/sbi/processor.DeleteIndividualSubcription (3 handlers)
FAIL	github.com/free5gc/bsf/pkg/service	1.248s
FAIL</pre>

free5gc-n3iwf
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/42zpkw9xbkl4sh34kkv4lwxb30yy039f-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./cmd
# github.com/free5gc/sctp
vendor/github.com/free5gc/sctp/sctp.go:504:18: assignment mismatch: 4 variables but c.SCTPRead returns 3 values
vendor/github.com/free5gc/sctp/sctp.go:845:21: assignment mismatch: 4 variables but c.conn.SCTPRead returns 3 values
vendor/github.com/free5gc/sctp/sctp.go:913:67: too many arguments in call to listenSCTPExtConfig
	have (string, *SCTPAddr, InitMsg, *RtoInfo, *AssocInfo, int, func(network string, address string, c syscall.RawConn) error)
	want (string, *SCTPAddr, InitMsg, func(network string, address string, c syscall.RawConn) error)
vendor/github.com/free5gc/sctp/sctp.go:923:3: too many arguments in call to dialSCTPExtConfig
	have (string, *SCTPAddr, *SCTPAddr, InitMsg, *RtoInfo, *AssocInfo, int, func(network string, address string, c syscall.RawConn) error)
	want (string, *SCTPAddr, *SCTPAddr, InitMsg, func(network string, address string, c syscall.RawConn) error)</pre>

free5gc-smf
<pre>2026-05-01T23:53:49.321934000Z [WARN][SMF][CTX] NRF Uri is empty! Using localhost as NRF IPv4 address.
2026-05-01T23:53:49.325691000Z [ERRO][SMF][PFCP] Failed to listen: listen udp :8805: bind: operation not permitted
2026-05-01T23:53:49.326395000Z [FATA][SMF][PFCP] panic: runtime error: invalid memory address or nil pointer dereference
goroutine 51 [running]:
runtime/debug.Stack()
	/nix/store/g0b45l45nlb1kqiywzja7fh49yn7lla5-go-1.26.2/share/go/src/runtime/debug/stack.go:26 +0x5e
github.com/free5gc/smf/internal/pfcp/udp.Run.func1()
	/nix/build/nix-6676-1982425305/source/internal/pfcp/udp/udp.go:26 +0x2b
panic({0x101901660?, 0x101abcfb0?})
	/nix/store/g0b45l45nlb1kqiywzja7fh49yn7lla5-go-1.26.2/share/go/src/runtime/panic.go:860 +0x13a
github.com/free5gc/smf/internal/pfcp/udp.Run(0x101a25bc8)
	/nix/build/nix-6676-1982425305/source/internal/pfcp/udp/udp.go:40 +0x151
github.com/free5gc/smf/internal/pfcp/message_test.TestSendHeartbeatResponse(0x1a15805a6d88)
	/nix/build/nix-6676-1982425305/source/internal/pfcp/message/send_test.go:29 +0x76
testing.tRunner(0x1a15805a6d88, 0x101a25b18)
	/nix/store/g0b45l45nlb1kqiywzja7fh49yn7lla5-go-1.26.2/share/go/src/testing/testing.go:2036 +0xea
created by testing.(*T).Run in goroutine 1
	/nix/store/g0b45l45nlb1kqiywzja7fh49yn7lla5-go-1.26.2/share/go/src/testing/testing.go:2101 +0x4c5
FAIL	github.com/free5gc/smf/internal/pfcp/message	1.051s
FAIL</pre>

free5gc-tngf
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/wxgap7h45is6lv6rrhainif534j2ki55-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./cmd
# github.com/free5gc/sctp
vendor/github.com/free5gc/sctp/sctp.go:504:18: assignment mismatch: 4 variables but c.SCTPRead returns 3 values
vendor/github.com/free5gc/sctp/sctp.go:845:21: assignment mismatch: 4 variables but c.conn.SCTPRead returns 3 values
vendor/github.com/free5gc/sctp/sctp.go:913:67: too many arguments in call to listenSCTPExtConfig
	have (string, *SCTPAddr, InitMsg, *RtoInfo, *AssocInfo, int, func(network string, address string, c syscall.RawConn) error)
	want (string, *SCTPAddr, InitMsg, func(network string, address string, c syscall.RawConn) error)
vendor/github.com/free5gc/sctp/sctp.go:923:3: too many arguments in call to dialSCTPExtConfig
	have (string, *SCTPAddr, *SCTPAddr, InitMsg, *RtoInfo, *AssocInfo, int, func(network string, address string, c syscall.RawConn) error)
	want (string, *SCTPAddr, *SCTPAddr, InitMsg, func(network string, address string, c syscall.RawConn) error)</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- free5gc-amf
- free5gc-bsf
- free5gc-n3iwf
- free5gc-smf
- free5gc-tngf

  :white_check_mark: 9 packages built:

- free5gc-ausf
- free5gc-chf
- free5gc-nef
- free5gc-nrf
- free5gc-nssf
- free5gc-pcf
- free5gc-udm
- free5gc-udr
- free5gc-upf

---

Error logs: `aarch64-darwin`

free5gc-amf
<pre>unpacking source archive /nix/store/qj3xlacfiijg5bh9j0c2i0l2ygjj953m-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./cmd
# github.com/free5gc/sctp
vendor/github.com/free5gc/sctp/sctp.go:504:18: assignment mismatch: 4 variables but c.SCTPRead returns 3 values
vendor/github.com/free5gc/sctp/sctp.go:845:21: assignment mismatch: 4 variables but c.conn.SCTPRead returns 3 values
vendor/github.com/free5gc/sctp/sctp.go:913:67: too many arguments in call to listenSCTPExtConfig
	have (string, *SCTPAddr, InitMsg, *RtoInfo, *AssocInfo, int, func(network string, address string, c syscall.RawConn) error)
	want (string, *SCTPAddr, InitMsg, func(network string, address string, c syscall.RawConn) error)
vendor/github.com/free5gc/sctp/sctp.go:923:3: too many arguments in call to dialSCTPExtConfig
	have (string, *SCTPAddr, *SCTPAddr, InitMsg, *RtoInfo, *AssocInfo, int, func(network string, address string, c syscall.RawConn) error)
	want (string, *SCTPAddr, *SCTPAddr, InitMsg, func(network string, address string, c syscall.RawConn) error)</pre>

free5gc-bsf
<pre>
[GIN-debug] GET    /nbsf-management/v1/      --&gt; github.com/free5gc/bsf/internal/sbi.getManagementRoutes.func1 (3 handlers)
[GIN-debug] POST   /nbsf-management/v1/pcfBindings --&gt; github.com/free5gc/bsf/internal/sbi/processor.CreatePCFBinding (3 handlers)
[GIN-debug] GET    /nbsf-management/v1/pcfBindings --&gt; github.com/free5gc/bsf/internal/sbi/processor.GetPCFBindings (3 handlers)
[GIN-debug] GET    /nbsf-management/v1/pcfBindings/:bindingId --&gt; github.com/free5gc/bsf/internal/sbi/processor.GetIndPCFBinding (3 handlers)
[GIN-debug] PATCH  /nbsf-management/v1/pcfBindings/:bindingId --&gt; github.com/free5gc/bsf/internal/sbi/processor.UpdateIndPCFBinding (3 handlers)
[GIN-debug] DELETE /nbsf-management/v1/pcfBindings/:bindingId --&gt; github.com/free5gc/bsf/internal/sbi/processor.DeleteIndPCFBinding (3 handlers)
[GIN-debug] POST   /nbsf-management/v1/pcf-ue-bindings --&gt; github.com/free5gc/bsf/internal/sbi/processor.CreatePCFforUEBinding (3 handlers)
[GIN-debug] GET    /nbsf-management/v1/pcf-ue-bindings --&gt; github.com/free5gc/bsf/internal/sbi/processor.GetPCFForUeBindings (3 handlers)
[GIN-debug] PATCH  /nbsf-management/v1/pcf-ue-bindings/:bindingId --&gt; github.com/free5gc/bsf/internal/sbi/processor.UpdateIndPCFforUEBinding (3 handlers)
[GIN-debug] DELETE /nbsf-management/v1/pcf-ue-bindings/:bindingId --&gt; github.com/free5gc/bsf/internal/sbi/processor.DeleteIndPCFforUEBinding (3 handlers)
[GIN-debug] POST   /nbsf-management/v1/pcf-mbs-bindings --&gt; github.com/free5gc/bsf/internal/sbi/processor.CreatePCFMbsBinding (3 handlers)
[GIN-debug] GET    /nbsf-management/v1/pcf-mbs-bindings --&gt; github.com/free5gc/bsf/internal/sbi/processor.GetPCFMbsBinding (3 handlers)
[GIN-debug] PATCH  /nbsf-management/v1/pcf-mbs-bindings/:bindingId --&gt; github.com/free5gc/bsf/internal/sbi/processor.ModifyIndPCFMbsBinding (3 handlers)
[GIN-debug] DELETE /nbsf-management/v1/pcf-mbs-bindings/:bindingId --&gt; github.com/free5gc/bsf/internal/sbi/processor.DeleteIndPCFMbsBinding (3 handlers)
[GIN-debug] POST   /nbsf-management/v1/subscriptions --&gt; github.com/free5gc/bsf/internal/sbi/processor.CreateIndividualSubcription (3 handlers)
[GIN-debug] PUT    /nbsf-management/v1/subscriptions/:subId --&gt; github.com/free5gc/bsf/internal/sbi/processor.ReplaceIndividualSubcription (3 handlers)
[GIN-debug] DELETE /nbsf-management/v1/subscriptions/:subId --&gt; github.com/free5gc/bsf/internal/sbi/processor.DeleteIndividualSubcription (3 handlers)
FAIL	github.com/free5gc/bsf/pkg/service	0.037s
FAIL</pre>

free5gc-n3iwf
<pre>unpacking source archive /nix/store/42zpkw9xbkl4sh34kkv4lwxb30yy039f-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./cmd
# github.com/free5gc/sctp
vendor/github.com/free5gc/sctp/sctp.go:504:18: assignment mismatch: 4 variables but c.SCTPRead returns 3 values
vendor/github.com/free5gc/sctp/sctp.go:845:21: assignment mismatch: 4 variables but c.conn.SCTPRead returns 3 values
vendor/github.com/free5gc/sctp/sctp.go:913:67: too many arguments in call to listenSCTPExtConfig
	have (string, *SCTPAddr, InitMsg, *RtoInfo, *AssocInfo, int, func(network string, address string, c syscall.RawConn) error)
	want (string, *SCTPAddr, InitMsg, func(network string, address string, c syscall.RawConn) error)
vendor/github.com/free5gc/sctp/sctp.go:923:3: too many arguments in call to dialSCTPExtConfig
	have (string, *SCTPAddr, *SCTPAddr, InitMsg, *RtoInfo, *AssocInfo, int, func(network string, address string, c syscall.RawConn) error)
	want (string, *SCTPAddr, *SCTPAddr, InitMsg, func(network string, address string, c syscall.RawConn) error)</pre>

free5gc-smf
<pre>2026-05-01T23:30:50.541459000Z [WARN][SMF][CTX] NRF Uri is empty! Using localhost as NRF IPv4 address.
2026-05-01T23:30:50.541672000Z [ERRO][SMF][PFCP] Failed to listen: listen udp :8805: bind: operation not permitted
2026-05-01T23:30:50.541851000Z [FATA][SMF][PFCP] panic: runtime error: invalid memory address or nil pointer dereference
goroutine 57 [running]:
runtime/debug.Stack()
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/runtime/debug/stack.go:26 +0x64
github.com/free5gc/smf/internal/pfcp/udp.Run.func1()
	/nix/build/nix-10650-3659169903/source/internal/pfcp/udp/udp.go:26 +0x2c
panic({0x1018e5380?, 0x101aa1ff0?})
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/runtime/panic.go:860 +0x12c
github.com/free5gc/smf/internal/pfcp/udp.Run(0x101a09748)
	/nix/build/nix-10650-3659169903/source/internal/pfcp/udp/udp.go:40 +0x120
github.com/free5gc/smf/internal/pfcp/message_test.TestSendHeartbeatResponse(0x33414d441448)
	/nix/build/nix-10650-3659169903/source/internal/pfcp/message/send_test.go:29 +0x74
testing.tRunner(0x33414d441448, 0x101a09698)
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/testing/testing.go:2036 +0xc4
created by testing.(*T).Run in goroutine 1
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/testing/testing.go:2101 +0x3a8
FAIL	github.com/free5gc/smf/internal/pfcp/message	0.026s
FAIL</pre>

free5gc-tngf
<pre>unpacking source archive /nix/store/wxgap7h45is6lv6rrhainif534j2ki55-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./cmd
# github.com/free5gc/sctp
vendor/github.com/free5gc/sctp/sctp.go:504:18: assignment mismatch: 4 variables but c.SCTPRead returns 3 values
vendor/github.com/free5gc/sctp/sctp.go:845:21: assignment mismatch: 4 variables but c.conn.SCTPRead returns 3 values
vendor/github.com/free5gc/sctp/sctp.go:913:67: too many arguments in call to listenSCTPExtConfig
	have (string, *SCTPAddr, InitMsg, *RtoInfo, *AssocInfo, int, func(network string, address string, c syscall.RawConn) error)
	want (string, *SCTPAddr, InitMsg, func(network string, address string, c syscall.RawConn) error)
vendor/github.com/free5gc/sctp/sctp.go:923:3: too many arguments in call to dialSCTPExtConfig
	have (string, *SCTPAddr, *SCTPAddr, InitMsg, *RtoInfo, *AssocInfo, int, func(network string, address string, c syscall.RawConn) error)
	want (string, *SCTPAddr, *SCTPAddr, InitMsg, func(network string, address string, c syscall.RawConn) error)</pre>
