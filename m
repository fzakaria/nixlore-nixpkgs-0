From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildMavenPackage: do not clobber env variables, use this to fix cryptomator env variables
Date: Sun, 22 Mar 2026 00:00:03 +0000
Message-ID: <502063.c4104953582@nixpkgs.nixlore.dev>
In-Reply-To: <502063@nixpkgs.nixlore.dev>
References: <502063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502063#issuecomment-4104953582
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`global-platform-pro` was probably broken in a subtle way by my https://github.com/NixOS/nixpkgs/pull/490354 PR earlier, this should fix that as well.
