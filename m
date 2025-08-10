From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama: build failure (regression) on aarch64-darwin
Date: Sun, 10 Aug 2025 07:50:36 +0000
Message-ID: <431464.c3172446933@nixpkgs.nixlore.dev>
In-Reply-To: <431464@nixpkgs.nixlore.dev>
References: <431464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431464#issuecomment-3172446933
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pretty sure it's an issue with Nix. The proposed patch also breaks `gpt-oss` models.
> 
> When building without Nix, all the test pass fine, and `gpt-oss` models work when running through `go run . serve`.

Could you provide the go version you are using on both?
