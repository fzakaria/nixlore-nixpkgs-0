From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wgpu-py: 0.23.0 -> 0.24.0
Date: Tue, 23 Sep 2025 13:27:36 +0000
Message-ID: <444525.c3324024103@nixpkgs.nixlore.dev>
In-Reply-To: <444525@nixpkgs.nixlore.dev>
References: <444525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444525#issuecomment-3324024103
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Change looks good to me.

Parts of wgpu-py were moved into [a separate package](https://rendercanvas.readthedocs.io/stable/index.html) in this release. We'll have to revert the update until that has been packaged.
