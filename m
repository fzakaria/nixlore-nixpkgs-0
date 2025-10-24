From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: CPUAccounting is deprecated
Date: Fri, 24 Oct 2025 09:58:20 +0000
Message-ID: <454999.c3442273411@nixpkgs.nixlore.dev>
In-Reply-To: <454999@nixpkgs.nixlore.dev>
References: <454999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454999#issuecomment-3442273411
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building *etcdserver* fails, however this affects the package and not the modules so it should be unrelated. It does block testing the kubelet change though.
The *prefect* tests seem to fail with `error: cannot coerce null to a string: null` regardless of this change, though that may be an issue on my behalf (i.e. the way I call the tests).
*waagent* tests pass successfully.
