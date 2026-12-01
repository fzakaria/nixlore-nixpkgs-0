From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bpftool: rename from bpftools, use preferred standalone sources
Date: Tue, 01 Dec 2026 11:12:44 +0000
Message-ID: <576066.c7309324852@nixpkgs.nixlore.dev>
In-Reply-To: <576066@nixpkgs.nixlore.dev>
References: <576066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576066#issuecomment-7309324852
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it belongs in this PR, but after this is merged it's probably time to drop `binutils-unwrapped_2_38` and friends
(`# Held back 2.38 release. Remove once all dependencies are ported to 2.39.`). I don't think I have the build bandwidth to test this PR at the moment unfortunately, it looks expensive.
