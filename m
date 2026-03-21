From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.kilocode.kilo-code: 4.124.0 -> 7.0.51
Date: Sat, 21 Mar 2026 01:00:32 +0000
Message-ID: <501472.c4101680143@nixpkgs.nixlore.dev>
In-Reply-To: <501472@nixpkgs.nixlore.dev>
References: <501472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501472#issuecomment-4101680143
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> $ file bin/kilo
> bin/kilo: ELF 64-bit LSB executable, ARM aarch64, version 1 (SYSV), dynamically linked, interpreter /lib/ld-musl-aarch64.so.1, BuildID[sha1]=eb5976b9579b432629262d41eb2dd8a9efabccf3, not stripped
> ```

Ah.. That's by bad, I did check that the extension worked to some extends, but did no go as far as running the agent ('cause I don't have an account), and did not see that it was a compiled binary.

I just noticed too that the nixpkgs are packaging `kilocode-cli`, which is now pulled from the legacy repository, but will have to be updated to the main one and will face the same packaging with bun issues.

I will try to package it with bun, and will look at what can be done to not do the woek twice for `kilocode-cli`.
