From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking]: Deprecate the NixOS activation script
Date: Wed, 22 Apr 2026 15:44:29 +0000
Message-ID: <475305.c4297676729@nixpkgs.nixlore.dev>
In-Reply-To: <475305@nixpkgs.nixlore.dev>
References: <475305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475305#issuecomment-4297676729
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Has a decision been made on what will be the default user/group manager service? Will it be `systemd-sysusers` or `userborn`?

As it stands, systemd-sysusers is not up to the task, it only manages system users. So userborn is currently the only viable alternative.
