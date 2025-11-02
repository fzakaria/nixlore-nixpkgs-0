From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvtop
Date: Sun, 02 Nov 2025 14:14:52 +0000
Message-ID: <456940.c3477997468@nixpkgs.nixlore.dev>
In-Reply-To: <456940@nixpkgs.nixlore.dev>
References: <456940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456940#issuecomment-3477997468
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hydra definitely shouldn’t be building this because CUDA packages have an unfree license.
> 
> As for why it’s marked broken: since [#437723](https://github.com/NixOS/nixpkgs/pull/437723) CUDA packages require `config.cudaSupport` be enabled.
> 
> See also:
> 
> * [doc: add CUDA changes to 25.11 release notes #456510](https://github.com/NixOS/nixpkgs/pull/456510)
> * [check-meta: custom remediation messages #456908](https://github.com/NixOS/nixpkgs/pull/456908)

cudaSupport isn't documented in `man configuration.nix`, though. How does one actually enable it?
