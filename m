From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Sun, 13 Sep 2026 13:19:04 +0000
Message-ID: <557896.c5653525759@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#issuecomment-5653525759
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest push does two things:
1. It rebases on staging as of this morning; and
2. It removes unnecessary imports that were added to the Swift compiler driver patch for `PATH`. This change will allow the patch to apply cleanly to Swift compiler driver 6.3.3.
