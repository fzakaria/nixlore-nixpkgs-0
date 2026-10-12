From: "barsikus007" <barsikus007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: add home directory to serviceConfig.BindPaths
Date: Mon, 12 Oct 2026 10:21:38 +0000
Message-ID: <483650.c6122317593@nixpkgs.nixlore.dev>
In-Reply-To: <483650@nixpkgs.nixlore.dev>
References: <483650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483650#issuecomment-6122317593
X-GitHub-Login: barsikus007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

syncoid user is configurable, so its better to set BindPaths via smth like `config.users.users.${cfg.user}.home`
