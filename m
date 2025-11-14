From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.11_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Fri, 14 Nov 2025 21:34:33 +0000
Message-ID: <444721.c3534666771@nixpkgs.nixlore.dev>
In-Reply-To: <444721@nixpkgs.nixlore.dev>
References: <444721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444721#issuecomment-3534666771
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ceph is in a sort of weird place: #455889 (note that qemu_full depends on it, which this PR fixes, but there are still some Python import errors in the NixOS tests).
