From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: don't clobber clang build with unwrapped compiler
Date: Fri, 24 Jul 2026 20:34:42 +0000
Message-ID: <537844.c5074146328@nixpkgs.nixlore.dev>
In-Reply-To: <537844@nixpkgs.nixlore.dev>
References: <537844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537844#issuecomment-5074146328
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to leak into the runtime dependencies, see #545194
