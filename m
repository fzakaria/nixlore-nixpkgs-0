From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tts: broken due to breaking change in transformers dependency
Date: Sat, 17 Jan 2026 02:45:39 +0000
Message-ID: <480827.c3762543017@nixpkgs.nixlore.dev>
In-Reply-To: <480827@nixpkgs.nixlore.dev>
References: <480827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480827#issuecomment-3762543017
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same in `release-25.11`. `tts` package needs update to the latest version ([v0.27.3](https://github.com/idiap/coqui-ai-TTS/releases/tag/v0.27.3) as of now) @Mic92 

BTW to repro the issue one doesn't even need to try converting text to speech. `tts --help` fails with the same stacktrace perfectly fine.

Considering basic functionality is broken, might need a smoke test.

Related: https://github.com/NixOS/nixpkgs/issues/456313
