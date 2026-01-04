From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gologin: init at 4.0.2
Date: Sun, 04 Jan 2026 21:09:59 +0000
Message-ID: <476954.r3625173523@nixpkgs.nixlore.dev>
In-Reply-To: <476954@nixpkgs.nixlore.dev>
References: <476954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476954#pullrequestreview-3625173523
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have to call it `package.nix` instead of `default.nix`, since the package is located under `pkgs/by-name`.
