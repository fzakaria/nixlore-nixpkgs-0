From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools: authentication and private repositories
Date: Mon, 23 May 2022 23:54:04 +0000
Message-ID: <30723.c1135251210@nixpkgs.nixlore.dev>
In-Reply-To: <30723@nixpkgs.nixlore.dev>
References: <30723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30723#issuecomment-1135251210
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: my workaround https://github.com/NixOS/nixpkgs/issues/30723#issuecomment-919550672 no longer works. It doesn't fail right away as before but much later in the process it still tries to re-download the image (which is in nix store already) and fails with the credentials error.
