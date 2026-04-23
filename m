From: "naminx" <naminx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_GNOME_Remote_Desktop:_Handover_daemon_never_starts_in_GDM_g?= =?utf-8?q?reeter_session_=E2=80=94_system-level_RDP_fails_with_ERRINFO=5F?= =?utf-8?q?CB=5FCONNECTION=5FCANCELLED?=
Date: Thu, 23 Apr 2026 08:57:38 +0000
Message-ID: <504490.c4303080497@nixpkgs.nixlore.dev>
In-Reply-To: <504490@nixpkgs.nixlore.dev>
References: <504490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504490#issuecomment-4303080497
X-GitHub-Login: naminx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try this patch. It works for me on nixos-25.11 (gnome-settings-daemon v49.1).

[fix-sharing-start-without-network.patch](https://github.com/user-attachments/files/27003764/fix-sharing-start-without-network.patch)

It's my backport (actually Opus 4.6 did the job) of this commit. The commit is likely to target version 50. I put the link here in the hope that if this is not merged by the time NixOS upgrades gnome-settings-daemon to v50.x, I will be able to find it easily.
https://gitlab.gnome.org/GNOME/gnome-settings-daemon/-/commit/65b257b6cb337db471196c7711d25ad231a79966
