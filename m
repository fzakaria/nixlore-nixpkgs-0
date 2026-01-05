From: "wilhelmines" <wilhelmines@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] versatiles: 2.0.1 -> 3.1.0
Date: Mon, 05 Jan 2026 17:13:38 +0000
Message-ID: <475868.c3711341125@nixpkgs.nixlore.dev>
In-Reply-To: <475868@nixpkgs.nixlore.dev>
References: <475868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475868#issuecomment-3711341125
X-GitHub-Login: wilhelmines
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently looking how to avoid building the package twice. Once release and once probably for testing. I asked the maintainer and he said that it should be okay to skip testing in the installation progress as its intensivly done before creating the releases. I hope to find a solution that combines testing with building once.
