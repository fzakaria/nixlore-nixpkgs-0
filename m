From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib/formats: use structuredAttrs instead of passAsFile
Date: Sun, 19 Apr 2026 14:22:09 +0000
Message-ID: <498928.c4276101366@nixpkgs.nixlore.dev>
In-Reply-To: <498928@nixpkgs.nixlore.dev>
References: <498928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498928#issuecomment-4276101366
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased. I did also replace `builtins.toFile` with `pkgs.writeText` because `toFile` apparently runs at eval time, which is not really what we want.
