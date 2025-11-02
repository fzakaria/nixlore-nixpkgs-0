From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wivrn
Date: Sun, 02 Nov 2025 23:30:23 +0000
Message-ID: <457833.c3478487813@nixpkgs.nixlore.dev>
In-Reply-To: <457833@nixpkgs.nixlore.dev>
References: <457833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457833#issuecomment-3478487813
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cudaSupport needs to be set in nixpkgs.config now AFAIK. You can also use `pkgsCuda`
