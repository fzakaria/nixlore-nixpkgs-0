From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cef-binary: 142.0.10 -> 147.0.10
Date: Sun, 26 Apr 2026 18:28:07 +0000
Message-ID: <513755.c4322700898@nixpkgs.nixlore.dev>
In-Reply-To: <513755@nixpkgs.nixlore.dev>
References: <513755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513755#issuecomment-4322700898
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm relatively sure that things will break when running Graphite with a CEF version that is not compatible with the cef-rs crate. CLI flags we need to run Graphite with changed between 143 and 147.
I would prefer overriding the version for Graphite (like other CEF applications do).
Currently working on improving the Graphite update script. It could update CEF version in the graphite package and align it with the version tested upstream.
