From: "Pheoxy" <Pheoxy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_bcachefs-tools:_fs_usage/top_fail_with_=E2=80=9CInvalid_arg?= =?utf-8?q?ument=E2=80=9D?=
Date: Sun, 03 Aug 2025 17:19:01 +0000
Message-ID: <430637.c3148572390@nixpkgs.nixlore.dev>
In-Reply-To: <430637@nixpkgs.nixlore.dev>
References: <430637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430637#issuecomment-3148572390
X-GitHub-Login: Pheoxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a conversation on IRC version `1.25.2` is apparently the one that fixes this issue as from that same chat older bcachefs-tools, we have `1.25.1` so not far behind 😅 should still work just be missing some fsck updates and counters.

Waiting for some other stuff to build then will override the package version and check if that actually fixes it.

Upstream also recommends using latest tagged with the latest kernel.
