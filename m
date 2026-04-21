From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extism-js: build from source
Date: Tue, 21 Apr 2026 10:20:45 +0000
Message-ID: <500048.c4287758697@nixpkgs.nixlore.dev>
In-Reply-To: <500048@nixpkgs.nixlore.dev>
References: <500048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500048#issuecomment-4287758697
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`extism-js-core` fails to build with `__structuredAttrs` without the fix from #487974 (presumably), which is in staging-next right now.
nixpkgs-vet is unhappy if I don't add `__structuredAttrs = true;`, so I guess we have to wait until that is sorted out, converting back to draft.

- https://github.com/NixOS/nixpkgs/pull/507470
