From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hercules-ci-agent: Fix build on aarch64-darwin
Date: Sat, 29 Nov 2025 11:42:38 +0000
Message-ID: <463879.c3591600058@nixpkgs.nixlore.dev>
In-Reply-To: <463879@nixpkgs.nixlore.dev>
References: <463879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463879#issuecomment-3591600058
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only thing we build from dyld are a couple of tools (`dsc_extractor` and `dyld_info`). I doubt it’s that. The issue is a missing symbol (`ensureSlot`) from `libnixexpr.dylib`.
