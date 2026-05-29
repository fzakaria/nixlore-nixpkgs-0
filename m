From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-facter-modules: NVIDIA driver incorrectly added to initrd modules, causing build failure
Date: Fri, 29 May 2026 04:03:23 +0000
Message-ID: <485579.c4570418264@nixpkgs.nixlore.dev>
In-Reply-To: <485579@nixpkgs.nixlore.dev>
References: <485579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485579#issuecomment-4570418264
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`modset` resulted in a build failure, however `i915` seems to work fine.
