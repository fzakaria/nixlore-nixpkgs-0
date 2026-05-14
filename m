From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maddy: 0.8.2 -> 0.9.5
Date: Thu, 14 May 2026 11:42:54 +0000
Message-ID: <515244.c4450364960@nixpkgs.nixlore.dev>
In-Reply-To: <515244@nixpkgs.nixlore.dev>
References: <515244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515244#issuecomment-4450364960
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine, but I can’t send mails anymore 😅
```
Mai 14 13:36:17 maddy[820451]: submission: incoming message        {"msg_id":…}
Mai 14 13:36:17 maddy[820451]: submission: aborted        {"msg_id":…}
Mai 14 13:36:17 maddy[820451]: submission: panic serving …: runtime error: invalid memory address or nil pointer dereference
Mai 14 13:36:17 maddy[820451]: goroutine 87 [running]:
Mai 14 13:36:17 maddy[820451]: runtime/debug.Stack()
Mai 14 13:36:17 maddy[820451]:         runtime/debug/stack.go:26 +0x5e
Mai 14 13:36:17 maddy[820451]: github.com/emersion/go-smtp.(*Conn).handle.func1()
Mai 14 13:36:17 maddy[820451]:         github.com/emersion/go-smtp@v0.21.3/conn.go:98 +0x9a
Mai 14 13:36:17 maddy[820451]: panic({0x1295460?, 0x1ee0f70?})
Mai 14 13:36:17 maddy[820451]:         runtime/panic.go:860 +0x13a
Mai 14 13:36:17 maddy[820451]: github.com/foxcpp/maddy/framework/log.(*Logger).Sublogger(...)
Mai 14 13:36:17 maddy[820451]:         github.com/foxcpp/maddy/framework/log/log.go:246
Mai 14 13:36:17 maddy[820451]: github.com/foxcpp/maddy/internal/target.DeliveryLogger(...)
Mai 14 13:36:17 maddy[820451]:         github.com/foxcpp/maddy/internal/target/delivery.go:27
Mai 14 13:36:17 maddy[820451]: github.com/foxcpp/maddy/internal/msgpipeline.(*MsgPipeline).StartDelivery(0x35942ebf4360, {0x15133f8, 0x35942ea229f0}, 0x35942ed76000, {0x35942ebbc0a8, 0x12})
Mai 14 13:36:17 maddy[820451]:         github.com/foxcpp/maddy/internal/msgpipeline/msgpipeline.go:126 +0x8f
Mai 14 13:36:17 maddy[820451]: github.com/foxcpp/maddy/internal/msgpipeline.(*msgpipelineDelivery).getDelivery(0x35942ea2a2a0, {0x15133f8, 0x35942ea229f0}, {0x15068a0, 0x35942ebf4360})
Mai 14 13:36:17 maddy[820451]:         github.com/foxcpp/maddy/internal/msgpipeline/msgpipeline.go:635 +0xa5
Mai 14 13:36:17 maddy[820451]: github.com/foxcpp/maddy/internal/msgpipeline.(*msgpipelineDelivery).AddRcpt(0x35942ea2a2a0, {0x15133f8, 0x35942ea229f0}, {0x35942ebbc108, 0x12}, {{0x0, 0x0, 0x0}, {0x0, 0x0}, ...})
Mai 14 13:36:17 maddy[820451]:         github.com/foxcpp/maddy/internal/msgpipeline/msgpipeline.go:366 +0x927
Mai 14 13:36:17 maddy[820451]: github.com/foxcpp/maddy/internal/msgpipeline.(*msgpipelineDelivery).AddRcpt(0x35942ea2a1c0, {0x15133f8, 0x35942ea229f0}, {0x35942ebbc108, 0x12}, {{0x0, 0x0, 0x0}, {0x0, 0x0}, ...})
Mai 14 13:36:17 maddy[820451]:         github.com/foxcpp/maddy/internal/msgpipeline/msgpipeline.go:371 +0x995
Mai 14 13:36:17 maddy[820451]: github.com/foxcpp/maddy/internal/endpoint/smtp.(*Session).rcpt(0x35942e9ed448, {0x15133f8, 0x35942ea229f0}, {0x35942e8f0380, 0x12}, 0x35942ec0c000)
Mai 14 13:36:17 maddy[820451]:         github.com/foxcpp/maddy/internal/endpoint/smtp/session.go:397 +0x21f
Mai 14 13:36:17 maddy[820451]: github.com/foxcpp/maddy/internal/endpoint/smtp.(*Session).Rcpt(0x35942e9ed448, {0x35942e8f0380, 0x12}, 0x35942ec0c000)
Mai 14 13:36:17 maddy[820451]:         github.com/foxcpp/maddy/internal/endpoint/smtp/session.go:364 +0x207
Mai 14 13:36:17 maddy[820451]: github.com/emersion/go-smtp.(*Conn).handleRcpt(0x35942eada160, {0x35942e8f0345?, 0x1c?})
Mai 14 13:36:17 maddy[820451]:         github.com/emersion/go-smtp@v0.21.3/conn.go:718 +0x69b
Mai 14 13:36:17 maddy[820451]: github.com/emersion/go-smtp.(*Conn).handle(0x35942eada160, {0x35942e8f0340?, 0x35942eada160?}, {0x35942e8f0345, 0x17})
Mai 14 13:36:17 maddy[820451]:         github.com/emersion/go-smtp@v0.21.3/conn.go:128 +0x457
Mai 14 13:36:17 maddy[820451]: github.com/emersion/go-smtp.(*Server).handleConn(0x35942e9f3b30, 0x35942eada160)
Mai 14 13:36:17 maddy[820451]:         github.com/emersion/go-smtp@v0.21.3/server.go:165 +0x29b
Mai 14 13:36:17 maddy[820451]: github.com/emersion/go-smtp.(*Server).Serve.func1()
Mai 14 13:36:17 maddy[820451]:         github.com/emersion/go-smtp@v0.21.3/server.go:121 +0xd4
Mai 14 13:36:17 maddy[820451]: created by github.com/emersion/go-smtp.(*Server).Serve in goroutine 32
Mai 14 13:36:17 maddy[820451]:         github.com/emersion/go-smtp@v0.21.3/server.go:118 +0x211
```
