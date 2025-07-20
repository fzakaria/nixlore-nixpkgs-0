From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: nginxui
Date: Sun, 20 Jul 2025 21:32:26 +0000
Message-ID: <426969.c3094806243@nixpkgs.nixlore.dev>
In-Reply-To: <426969@nixpkgs.nixlore.dev>
References: <426969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426969#issuecomment-3094806243
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to package this, but I get `go: go.mod requires go >= 1.24.5 (running go 1.24.3; GOTOOLCHAIN=local)`. This is because nixpkgs' version of go is 1.24.4. I think building a separate version of go just for this package is a bit excessive, so I'll talk to upstream about this.
