From: "pascalj" <pascalj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-ios: patch paths
Date: Fri, 19 Sep 2025 07:49:49 +0000
Message-ID: <429776.c3311040197@nixpkgs.nixlore.dev>
In-Reply-To: <429776@nixpkgs.nixlore.dev>
References: <429776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429776#issuecomment-3311040197
X-GitHub-Login: pascalj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks the package on darwin (since `net-tools` and `iproute2` are not available). I'll create a PR when I have a minute.
