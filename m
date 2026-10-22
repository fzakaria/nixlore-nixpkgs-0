From: "Loligh" <Loligh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/esphome: add stateDir option
Date: Thu, 22 Oct 2026 21:21:03 +0000
Message-ID: <562404.c6351579626@nixpkgs.nixlore.dev>
In-Reply-To: <562404@nixpkgs.nixlore.dev>
References: <562404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562404#issuecomment-6351579626
X-GitHub-Login: Loligh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I personally use this to put the data directories of all my services in one place so they can be backed up easily. The option to change the data directory exists in most modules so i thought it was standard. Sure you can achieve the same with a bind mount, but this seems a lot cleaner, especially since it's such a minor change.
