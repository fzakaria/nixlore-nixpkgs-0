From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/users-groups: move home directory creation to systemd-tmpfiles
Date: Tue, 07 Oct 2025 06:12:12 +0000
Message-ID: <449251.r3308540571@nixpkgs.nixlore.dev>
In-Reply-To: <449251@nixpkgs.nixlore.dev>
References: <449251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449251#pullrequestreview-3308540571
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I still think this is a good idea and would like to see it done. But since the original work, I believe both systemd-sysusers and userborn have arrived as alternatives to `update-users-groups.pl`. IIUC looking at other code, these tmpfiles need to be disabled when the other things are used.

/cc @nikstur

Granted, I'm not entirely convinced we shouldn't be using tmpfiles in those cases all the same.

EDIT: Actually it looks like both of those also already use tmpfiles themselves. Can we just unify all three of these then?
