From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] treewide: expand pythonPath bash array for structuredAttrs for buildPythonPath
Date: Tue, 27 Jan 2026 13:49:37 +0000
Message-ID: <484355.c3805323583@nixpkgs.nixlore.dev>
In-Reply-To: <484355@nixpkgs.nixlore.dev>
References: <484355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484355#issuecomment-3805323583
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pure-maps` is already broken on hydra, `hplipWithPlugin` is not built on hydra, but the build failure is because it can't download some source file.
