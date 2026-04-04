From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-25.11] python3Packages.gradio: mark insecure
Date: Sat, 04 Apr 2026 11:45:21 +0000
Message-ID: <500876.c4186992855@nixpkgs.nixlore.dev>
In-Reply-To: <500876@nixpkgs.nixlore.dev>
References: <500876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500876#issuecomment-4186992855
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but then i saw the [breaking changes](https://www.gradio.app/main/guides/gradio-6-migration-guide), and opted not to backport.

I'm confused.  So upgrade to gradio 6 has breaking changes.  Therefore you're still forcing people to upgrade to gradio 6, only in addition they need to pull all nixos-unstable changes?
