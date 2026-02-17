From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxtype,voxtype-{vulkan,onnx}: init at 0.6.3
Date: Tue, 17 Feb 2026 20:33:22 +0000
Message-ID: <491124.c3916953399@nixpkgs.nixlore.dev>
In-Reply-To: <491124@nixpkgs.nixlore.dev>
References: <491124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491124#issuecomment-3916953399
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DuskyElf Maybe that will help: https://codeberg.org/tazz4843/whisper-rs#troubleshooting

> * I get a panic during binding generation build!
>    * You can attempt to fix it yourself, or you can set the `WHISPER_DONT_GENERATE_BINDINGS` environment variable.
>      This skips attempting to build the bindings whatsoever and copies the existing ones. They may be out of date, but it's better than nothing.
>        * `WHISPER_DONT_GENERATE_BINDINGS=1 cargo build`
