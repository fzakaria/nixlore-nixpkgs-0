From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Immich: Problems with machine-learning
Date: Mon, 10 Nov 2025 19:00:03 +0000
Message-ID: <459159.c3513446126@nixpkgs.nixlore.dev>
In-Reply-To: <459159@nixpkgs.nixlore.dev>
References: <459159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459159#issuecomment-3513446126
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The config looks boring. I added 3 files: nix.json -> the config from the nix immich server with problems, deb.json -> the config file from the debian docker instance and nix_new.json -> the config file from the new nix immich server using the internal db. 
I removed some smtp configs, they contain password and so on.

[deb.json](https://github.com/user-attachments/files/23460774/deb.json)
[nix_new.json](https://github.com/user-attachments/files/23460775/nix_new.json)
[nix.json](https://github.com/user-attachments/files/23460773/nix.json)
