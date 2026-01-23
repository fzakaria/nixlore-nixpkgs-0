From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia-bin: remove upstream tests in installCheck
Date: Fri, 23 Jan 2026 01:32:39 +0000
Message-ID: <429669.c3787700266@nixpkgs.nixlore.dev>
In-Reply-To: <429669@nixpkgs.nixlore.dev>
References: <429669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429669#issuecomment-3787700266
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a reason we should run the full upstream test suite when installing julia-bin, which just involves downloading their pre-built binary anyways?

We do patchelf and other stuff on these binaries, which might break them.
