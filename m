From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntsync: new module for improved wine/proton sync compat, enabled by default with Steam
Date: Thu, 14 May 2026 16:51:01 +0000
Message-ID: <516311.c4452756800@nixpkgs.nixlore.dev>
In-Reply-To: <516311@nixpkgs.nixlore.dev>
References: <516311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516311#issuecomment-4452756800
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's a bit overkill to have a new module just for setting `boot.kernelModules = [ "ntsync" ];`
