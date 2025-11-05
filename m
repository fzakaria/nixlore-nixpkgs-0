From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electron-source.electron_36: remove, electron_36-bin: mark as insecure
Date: Wed, 05 Nov 2025 17:47:48 +0000
Message-ID: <458485.c3492563035@nixpkgs.nixlore.dev>
In-Reply-To: <458485@nixpkgs.nixlore.dev>
References: <458485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458485#issuecomment-3492563035
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pluiedev since gfn-electron was already behind in the last round and is now the last package depending on electron_35, and has also been officially abandoned upstream, I have removed it for now. Feel free to revert if you want to re-add your own updated fork.
