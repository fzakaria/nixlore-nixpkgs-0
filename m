From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_ciscoPacketTracer8:_8.2.2_=E2=86=92_9.0.0?=
Date: Fri, 03 Jul 2026 07:22:21 +0000
Message-ID: <475698.c4873762396@nixpkgs.nixlore.dev>
In-Reply-To: <475698@nixpkgs.nixlore.dev>
References: <475698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475698#issuecomment-4873762396
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@M1ghtyC4ps Can you explain what bugs did you experience? If you can narrow it down, were they upstream or packaging bugs? 

I've been using it for a subject and it was working fine, my only annoyances were:
- .pkt and other file formats are not opening with packet tracer, fix is at: https://github.com/NixOS/nixpkgs/pull/496181
- the saved file format is not compatible/openable in version 8, so if I made a topology at home on NixOS, I couldn't open it on school computers
