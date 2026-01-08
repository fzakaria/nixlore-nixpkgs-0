From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.datalad: fix src hash
Date: Thu, 08 Jan 2026 14:39:14 +0000
Message-ID: <475428.c3724174065@nixpkgs.nixlore.dev>
In-Reply-To: <475428@nixpkgs.nixlore.dev>
References: <475428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475428#issuecomment-3724174065
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on [the diff](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/python3Packages_datalad/src.diff.log), it seems related to https://github.com/NixOS/nixpkgs/issues/471498#issuecomment-3706944858. Maybe it's github changing the behavior and be resolved in the same way with the fetchLFS maybe? I haven't had time to dig into it, but I think this kind of thing is touching a lot of python packages.
