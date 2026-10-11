From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/ovn: init module
Date: Sun, 11 Oct 2026 12:47:41 +0000
Message-ID: <566699.c6109180023@nixpkgs.nixlore.dev>
In-Reply-To: <566699@nixpkgs.nixlore.dev>
References: <566699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566699#issuecomment-6109180023
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adamcstephens This should be ready now. From the previous version you considered, the following changed:

- patched ovn-ctl to support --no-monitor for db services (patch sent to upstream)
- used --no-monitor and switched to forking for db services
- added another patch to stabilize one test failure in system suite
- added myself as maintainer for ovs nixos module and its nixos test
