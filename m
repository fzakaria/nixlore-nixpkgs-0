From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seaweedfs: 4.12 -> 4.16
Date: Sat, 07 Mar 2026 15:14:55 +0000
Message-ID: <495833.c4016683702@nixpkgs.nixlore.dev>
In-Reply-To: <495833@nixpkgs.nixlore.dev>
References: <495833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495833#issuecomment-4016683702
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 495833`
Commit: `436056af01c5d7d5bb3112b4ee3c96d23e5657f1`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- seaweedfs

---

Error logs: `x86_64-linux`

seaweedfs
<pre>created by google.golang.org/grpc/internal/transport.NewHTTP2Client in goroutine 1771
	/build/source/vendor/google.golang.org/grpc/internal/transport/http2_client.go:467 +0x244b

goroutine 1777 [chan receive]:
google.golang.org/grpc/internal/grpcsync.(*CallbackSerializer).run(0xc000c0e510, {0x135cde0, 0xc000c13180})
	/build/source/vendor/google.golang.org/grpc/internal/grpcsync/callback_serializer.go:88 +0xe5
created by google.golang.org/grpc/internal/grpcsync.NewCallbackSerializer in goroutine 1761
	/build/source/vendor/google.golang.org/grpc/internal/grpcsync/callback_serializer.go:52 +0x11a

goroutine 1801 [select]:
google.golang.org/grpc/internal/transport.(*controlBuffer).get(0xc000a27180, 0x1)
	/build/source/vendor/google.golang.org/grpc/internal/transport/controlbuf.go:425 +0x108
google.golang.org/grpc/internal/transport.(*loopyWriter).run(0xc00048c0a0)
	/build/source/vendor/google.golang.org/grpc/internal/transport/controlbuf.go:602 +0x78
google.golang.org/grpc/internal/transport.NewHTTP2Client.func6()
	/build/source/vendor/google.golang.org/grpc/internal/transport/http2_client.go:469 +0xd2
created by google.golang.org/grpc/internal/transport.NewHTTP2Client in goroutine 1810
	/build/source/vendor/google.golang.org/grpc/internal/transport/http2_client.go:467 +0x244b
FAIL	github.com/seaweedfs/seaweedfs/test/volume_server/grpc	600.011s
FAIL</pre>
