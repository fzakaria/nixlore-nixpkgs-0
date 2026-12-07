From: "sjagoe" <sjagoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-boot: specialisation entries sort non-deterministically under their parent generation
Date: Mon, 07 Dec 2026 09:01:39 +0000
Message-ID: <545138.c7477008153@nixpkgs.nixlore.dev>
In-Reply-To: <545138@nixpkgs.nixlore.dev>
References: <545138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545138#issuecomment-7477008153
X-GitHub-Login: sjagoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or, at minimum, fix the sortKey docs to stop promising name-based ordering that content-hash filenames cannot deliver.

I don't think this is a viable fix because of the unstable boot ordering; each generation you don't know what your default boot entry will be. At minimum that must be stable (and should be the base configuration). It would be fine if the issue was only sorting of the specialisation entries.
