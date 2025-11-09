From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima: 1.2.2 -> 2.0.1
Date: Sun, 09 Nov 2025 16:57:01 +0000
Message-ID: <460087.c3508521405@nixpkgs.nixlore.dev>
In-Reply-To: <460087@nixpkgs.nixlore.dev>
References: <460087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460087#issuecomment-3508521405
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mentioning the relevant maintainers and contributors:

@aaschmid, @tricktron
I performed a quick colima test as described above. Please advise if further work is required on my side.

@devusb This version includes [patch](https://github.com/lima-vm/lima/commit/75079f679b196d06904de2a63c5add3948706e2f) for https://github.com/NixOS/nixpkgs/pull/458941/files#diff-840a70981501512f34a09ede7c13ba52b5fffe457d03e82d47a52f37b34ba2d2R45-R48.
Our two PRs will logically conflict. I don't mind which PR lands first. If yours lands first, I will manually recreate this PR.
