From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libjpeg_turbo: 3.1.4.1 -> 3.2.0
Date: Sat, 05 Sep 2026 11:34:12 +0000
Message-ID: <560100.c5551485594@nixpkgs.nixlore.dev>
In-Reply-To: <560100@nixpkgs.nixlore.dev>
References: <560100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560100#issuecomment-5551485594
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to test this and possibly provide a followup PR to set strictDeps/structuredAttrs, but If I set `enableJava = true`, I'm seeing infinite recursion: `libjpeg_turbo <- openjdk <- cups <- libjpeg ( = libjpeg_turbo)` (edit: even before this PR).
