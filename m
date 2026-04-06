From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Mon, 06 Apr 2026 20:13:08 +0000
Message-ID: <494583.c4194735499@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-4194735499
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Based on https://github.com/ceph/ceph/blob/489fcd2a2b26616f5b401fac55b4b2be21f2525f/systemd/CMakeLists.txt#L9-L10, it should be `lib.cmakeOptionType "path" "SYSTEMD_SYSTEM_UNIT_DIR" "${placeholder "out"}/lib/systemd/system"`. Does that not work?

Yes. It fails with all of *string*, *path*, and *filepath*.
