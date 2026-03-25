From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinyxxd: 1.3.11 -> 1.3.14
Date: Wed, 25 Mar 2026 21:40:33 +0000
Message-ID: <502903.rc2991219875@nixpkgs.nixlore.dev>
In-Reply-To: <502903.rc2990912088@nixpkgs.nixlore.dev>
References: <502903@nixpkgs.nixlore.dev> <502903.rc2990912088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502903#discussion_r2991219875
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvmaf/xxd.nix b/pkgs/by-name/li/libvmaf/xxd.nix

Wasn’t the idea of `tinyxxd` to be used as a mass‐rebuild dependency to avoid `vim` getting pulled in to chains like this? I’m not clear on why we’d want to keep it out of closures.
