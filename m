From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bluebubbles: pulling non-free dependencies without warning
Date: Tue, 09 Sep 2025 05:49:47 +0000
Message-ID: <441250.c3268968002@nixpkgs.nixlore.dev>
In-Reply-To: <441250@nixpkgs.nixlore.dev>
References: <441250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441250#issuecomment-3268968002
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This wasn't intentional, just something hadn't thought of. It's unavoidable; nixpkgs doesn't require full source compilation and encourages the use of vendor hashes, so there are bound to be a lot of bugs. You can open a pull request to fix this.
