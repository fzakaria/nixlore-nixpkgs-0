From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxtype,voxtype-{vulkan,onnx}: init at 0.6.3
Date: Tue, 17 Feb 2026 10:10:37 +0000
Message-ID: <491124.c3913616302@nixpkgs.nixlore.dev>
In-Reply-To: <491124@nixpkgs.nixlore.dev>
References: <491124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491124#issuecomment-3913616302
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if this should include wtype and wl-clipboard, as they are only useful in some DM, the tool itself has many other backends, and they are all taken from PATH. IMHO it's better to leave that to the final user.

I agree, this seems unflexible. A possible solution would be to have a waylandPackages option as argument which defaults to the packages suggested by voxtype, but allows the user to override them using `voxtype.override { waylandPackages = [...]}`. Another solution would be to leave that to a configuration module (nixpkgs or home-manager).
