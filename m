From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: don't clobber clang build with unwrapped compiler
Date: Sun, 05 Jul 2026 22:34:14 +0000
Message-ID: <537844.c4887823236@nixpkgs.nixlore.dev>
In-Reply-To: <537844@nixpkgs.nixlore.dev>
References: <537844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537844#issuecomment-4887823236
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm you are right yeah, splicing did the trick before with `nativeBuildInputs` I suppose?
