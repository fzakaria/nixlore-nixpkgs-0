From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive*: fails to build with docs
Date: Sun, 29 Mar 2026 13:55:41 +0000
Message-ID: <504525.c4150209703@nixpkgs.nixlore.dev>
In-Reply-To: <504525@nixpkgs.nixlore.dev>
References: <504525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504525#issuecomment-4150209703
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 404 error is to be expected, it's the failure to connect to texlive.info that's worrying. Norbert's server has been having issues with bots recently, and we are not helping.

We must wait for master to receive the final TeX Live 2025, which is fully mirrored, and the `.withDocs` patch, which will cache the doc containers. For the future `texliveUnstable`, we'll have to be creative – we can't rely on the texlive.info daily snapshots any more.
