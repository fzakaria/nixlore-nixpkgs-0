From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.ms-python.vscode-python-envs: switch to platform specific binaries
Date: Fri, 21 Aug 2026 22:06:48 +0000
Message-ID: <527062.c5375901348@nixpkgs.nixlore.dev>
In-Reply-To: <527062@nixpkgs.nixlore.dev>
References: <527062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527062#issuecomment-5375901348
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to append to my review, because I forgot to comment it on my review:
- package builds on x86_64-linux
- extension seems to work fine (no popup appears, environments are detected correctly)
- (no packages from nixpkgs are depending on this one, so no reverse dependency is affected)
