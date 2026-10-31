From: "knightpp" <knightpp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: Cannot build without d3d12 and microsoft-experimental
Date: Sat, 31 Oct 2026 11:57:18 +0000
Message-ID: <581378.c6543056298@nixpkgs.nixlore.dev>
In-Reply-To: <581378@nixpkgs.nixlore.dev>
References: <581378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581378#issuecomment-6543056298
X-GitHub-Login: knightpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2\. Why are you overriding this at all?

To save time compiling newer version of mesa. 

UPD: added note that both d3d12 gallium driver and microsoft-experimental vulkanDrivers are currently required to build this mesa package.
