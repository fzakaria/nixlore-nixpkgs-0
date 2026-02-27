From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/cygwin: add cross bootstrap tools
Date: Fri, 27 Feb 2026 03:45:47 +0000
Message-ID: <475998.c3970565186@nixpkgs.nixlore.dev>
In-Reply-To: <475998@nixpkgs.nixlore.dev>
References: <475998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475998#issuecomment-3970565186
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't want to block @corngood, and he made some good points about exotic platforms have enough "innovation budget already", but I do think this should be reworked as soon as the time comes to upload bootstrap binary binaries to `nixos.org` -- at that point, we're better just depending on the cross-compiled bootstrap tools directly.
