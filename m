From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airshipper: fix panic on wayland
Date: Wed, 05 Nov 2025 13:07:50 +0000
Message-ID: <458641.r3421908648@nixpkgs.nixlore.dev>
In-Reply-To: <458641@nixpkgs.nixlore.dev>
References: <458641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458641#pullrequestreview-3421908648
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`LD_LIBRARY_PATH` is discouraged, any reason why patchelf or better `autoPatchelfHook` didn't work here?
