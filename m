From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cuda_compat
Date: Mon, 23 Feb 2026 07:49:33 +0000
Message-ID: <491419.c3943187269@nixpkgs.nixlore.dev>
In-Reply-To: <491419@nixpkgs.nixlore.dev>
References: <491419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491419#issuecomment-3943187269
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That worked! But why is this option required?
> 
> Typically you wouldn't want to allow an unsupported system, right? 

You are correct, by default this option is off. But you are using `devenv-nixpkgs` that enables it here: https://github.com/cachix/devenv-nixpkgs/blob/main/default.nix#L40, so you would have to disable it yourself.
