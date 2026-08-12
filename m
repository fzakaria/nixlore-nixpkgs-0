From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap: enable structuredAttrs for libc, move env variable into env for patchelf
Date: Wed, 12 Aug 2026 12:36:04 +0000
Message-ID: <551835.r4916528524@nixpkgs.nixlore.dev>
In-Reply-To: <551835@nixpkgs.nixlore.dev>
References: <551835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551835#pullrequestreview-4916528524
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I take that the only dependency for structuredAttrs is the `source` built-in in Bash, and basic shell array primitives? If so, I could try and see if this could be enabled even within most of minimal-bootstrap.
