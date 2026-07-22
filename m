From: "mslxl" <mslxl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] subminer: init at 0.19.6
Date: Wed, 22 Jul 2026 18:34:05 +0000
Message-ID: <544228.c5049964195@nixpkgs.nixlore.dev>
In-Reply-To: <544228@nixpkgs.nixlore.dev>
References: <544228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544228#issuecomment-5049964195
X-GitHub-Login: mslxl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`desktopToDarwinBundle` has an issue when the exec field contains parameters，this causes non-deterministic builds. I've created a wrapper for darwin to avoid the problem in temp.

I'll create an issue about it in a few days later.
