From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantus: init at 0.4.0
Date: Mon, 22 Dec 2025 16:10:28 +0000
Message-ID: <472964.rc2640415565@nixpkgs.nixlore.dev>
In-Reply-To: <472964.patch.84664fb9bbc8@nixpkgs.nixlore.dev>
References: <472964@nixpkgs.nixlore.dev> <472964.patch.84664fb9bbc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472964#discussion_r2640415565
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cantus/package.nix b/pkgs/by-name/ca/cantus/package.nix

I wonder if you can put these two in `runtimeDependencies` and add `autoPatchelfHook` to `nativeBuildInputs`?

If it doesn't work, at least you can switch to `makeBinaryWrapper` as you are not using shell workarounds
