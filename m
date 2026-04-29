From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmtrust: init at 0.1.0
Date: Wed, 29 Apr 2026 19:06:32 +0000
Message-ID: <510650.c4346739651@nixpkgs.nixlore.dev>
In-Reply-To: <510650@nixpkgs.nixlore.dev>
References: <510650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510650#issuecomment-4346739651
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A suggestion: if I understand correctly, nmtrust only needs to query nm over dbus and to run systemctl start commands. At least for the systemctl start part, it could be done as an unprivileged user with a dedicated polkit rule: see https://cockpit-project.org/guide/latest/feature-systemd for a random example. This way, you could make nmtrust unprivileged.
