From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: use toFile instead of passAsFile
Date: Tue, 24 Mar 2026 05:45:22 +0000
Message-ID: <502719.c4115556188@nixpkgs.nixlore.dev>
In-Reply-To: <502719@nixpkgs.nixlore.dev>
References: <502719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502719#issuecomment-4115556188
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I hadn't even thought of that! Sounds great, and thanks for working in this. Can't press the green button from the phone, but consider approved. If you can add a note about structured attrs to the commit message that'd be great

On 23 March 2026 20:48:04 UTC, Stefan Frijters ***@***.***> wrote:
>SFrijters left a comment (NixOS/nixpkgs#502719)
>
>This is part of the effort of preparing nixpkgs for `__structuredAttrs` to be enabled by default in the future. `passAsFile` doesn't work with `__structuredAttrs`, so I'm trying to replace as many blockers as possible with an alternative.
>
