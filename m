From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pandoralauncher: init at 2.7.3
Date: Thu, 15 Jan 2026 07:58:25 +0000
Message-ID: <479811.c3753336644@nixpkgs.nixlore.dev>
In-Reply-To: <479811@nixpkgs.nixlore.dev>
References: <479811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479811#issuecomment-3753336644
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably need to wrap `libGL` and other graphics dependencies. You can take a look on how [prismlauncher](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/pr/prismlauncher/package.nix) did it. They provide the `prismlauncher-unwrapped` version with just the built binary and the `prismlauncher` package which uses the output of `prismlauncher-unwrapped` and wraps it with the necessary dependencies (and java).
