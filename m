From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-borgmatic-exporter: 0.4.0 -> 0.5.0
Date: Wed, 06 May 2026 09:23:42 +0000
Message-ID: <516963.c4386695876@nixpkgs.nixlore.dev>
In-Reply-To: <516963@nixpkgs.nixlore.dev>
References: <516963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516963#issuecomment-4386695876
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for updating this! I'm not very active in nixpkgs, so I'm probably not aware of the respective conventions. Could you explain what `__structuredAttrs` was added for and, if you see this as sensible, add that explanation to the commit message as well?

https://github.com/NixOS/nixpkgs/blob/604c5405fba03511aa111193f3aeeb6d4c636094/doc/stdenv/stdenv.chapter.md#__structuredattrs-var-stdenv-__structuredattrs

`__structuredAttrs` passes derivation attributes to the builder in a structured form instead of environment variables, avoiding type loss. It’s the recommended default for new packages and also enforced for new packages.
