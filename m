From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lsfg-vk-2.0.0
Date: Tue, 06 Oct 2026 10:36:52 +0000
Message-ID: <570824.c6014456545@nixpkgs.nixlore.dev>
In-Reply-To: <570824@nixpkgs.nixlore.dev>
References: <570824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570824#issuecomment-6014456545
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure this is an home-manager thing. Can you try setting `home-manager.useGlobalPkgs = true;` or `nixpkgs.config.allowUnfree = true;` but in your home-manager config?
