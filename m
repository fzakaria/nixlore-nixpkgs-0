From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libmamba: 2.4.0 -> 2.6.2
Date: Tue, 02 Jun 2026 13:11:28 +0000
Message-ID: <522767.c4602712106@nixpkgs.nixlore.dev>
In-Reply-To: <522767@nixpkgs.nixlore.dev>
References: <522767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522767#issuecomment-4602712106
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mamba didn't work for me as it tried to reference an environment placed at the output binary path that is located in the store by default. I mostly just took inspiration by what conda did. Didn't run into any runtime issues while testing.

https://github.com/NixOS/nixpkgs/blob/6bce0864a43e593dd4d9b43de70d859fc1679670/pkgs/development/python-modules/conda/default.nix#L68-L79
