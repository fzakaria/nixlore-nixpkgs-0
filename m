From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencsg: fix runtime loading of libGL
Date: Tue, 01 Dec 2026 08:44:00 +0000
Message-ID: <595136.c7305706002@nixpkgs.nixlore.dev>
In-Reply-To: <595136@nixpkgs.nixlore.dev>
References: <595136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595136#issuecomment-7305706002
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That test relies on causing a failure on purpose by injecting a file path of 300 characters in length. It seems that on bcachefs a different error code is returned than the test or FS API relies on so it fails like this.

Is your /nix store on bcachefs?

In any case, this seems unrelated to this change.
