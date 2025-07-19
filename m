From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdr10plus_tool: 1.7.0 -> 1.7.1
Date: Sat, 19 Jul 2025 08:28:15 +0000
Message-ID: <426181.c3092161469@nixpkgs.nixlore.dev>
In-Reply-To: <426181@nixpkgs.nixlore.dev>
References: <426181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426181#issuecomment-3092161469
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay looks like this "cargo" is actually `cargo-c`, which has been on 10.2 in Nixpkgs for a long time. https://github.com/NixOS/nixpkgs/pull/413726

10.14 release ["adds" support](https://github.com/lu-zero/cargo-c/releases/tag/v0.10.14) for cargo 1.89 hence the confusion.
