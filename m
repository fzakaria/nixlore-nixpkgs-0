From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.cut: init at 2.2.0-unstable-2023-11-21
Date: Wed, 07 Jan 2026 15:13:23 +0000
Message-ID: <477579.c3719335994@nixpkgs.nixlore.dev>
In-Reply-To: <477579@nixpkgs.nixlore.dev>
References: <477579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477579#issuecomment-3719335994
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you mean by this?

It uses install with `755`, buildLua uses install with `644`. So it produces files with (r+w) instead of (r). Is there a reason for this?
