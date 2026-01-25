From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocm-modules: use clr.localGpuTargets everywhere
Date: Sun, 25 Jan 2026 01:39:40 +0000
Message-ID: <482549.c3795811671@nixpkgs.nixlore.dev>
In-Reply-To: <482549@nixpkgs.nixlore.dev>
References: <482549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482549#issuecomment-3795811671
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff looks good, some of those might need more complicated handling that intersects w/ a known good list and picks a substitute target if none match, have you tested much with a few common specific ISAs?
