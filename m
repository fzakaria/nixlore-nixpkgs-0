From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tzpfms: init
Date: Sun, 10 May 2026 03:44:42 +0000
Message-ID: <517991.c4414363641@nixpkgs.nixlore.dev>
In-Reply-To: <517991@nixpkgs.nixlore.dev>
References: <517991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517991#issuecomment-4414363641
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My suggestion is that the `zfs-import-${pool}.service` systemd units we make should use [systemd credentials](https://systemd.io/CREDENTIALS/) to access keys that are not the standard ZFS key locations. I'm sorry this is getting in the way of this PR; really this is technical debt that we should have solved at some point before already. But this PR is the thing that's prompting me to suggest that now is a good time to do it.
