From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apksigner: use jre_minimal
Date: Thu, 08 Jan 2026 10:25:52 +0000
Message-ID: <477814.c3723208241@nixpkgs.nixlore.dev>
In-Reply-To: <477814@nixpkgs.nixlore.dev>
References: <477814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477814#issuecomment-3723208241
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the "whole separate JRE" is 66.4 MiB, the the jdk_headless is 563.1 MiB. The modules can be checked with `jdeps -s`
