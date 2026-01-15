From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shaderc: fix pc file generation
Date: Thu, 15 Jan 2026 22:05:03 +0000
Message-ID: <480475.c3757103497@nixpkgs.nixlore.dev>
In-Reply-To: <480475@nixpkgs.nixlore.dev>
References: <480475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480475#issuecomment-3757103497
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The broken pc files should be generally harmless, it seems like `ffmpeg` just does its own postprocessing on the `pkg-config` output which causes the incorrect interpretation. I think this can wait on staging.
