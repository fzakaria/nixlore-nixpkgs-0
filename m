From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sabnzbd: bump version threshold for allowConfigWrite flag
Date: Sun, 01 Feb 2026 20:10:51 +0000
Message-ID: <479803.c3831895019@nixpkgs.nixlore.dev>
In-Reply-To: <479803@nixpkgs.nixlore.dev>
References: <479803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479803#issuecomment-3831895019
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This erased my local sabnzdb config. People running nixos-unstable branch with the stateVersion set to 25.11 and didn't set this attr explicitly will have their local config erased on update. =(
