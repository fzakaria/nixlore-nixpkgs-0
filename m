From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cockpit-{files,machines,podman}: init packages
Date: Mon, 29 Sep 2025 18:24:36 +0000
Message-ID: <447043.c3348419305@nixpkgs.nixlore.dev>
In-Reply-To: <447043@nixpkgs.nixlore.dev>
References: <447043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447043#issuecomment-3348419305
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's because `cockpit-machines` is using the Python interpreter in `cockpit`. That interpreter needs to be wrapped with `libosinfo` somehow so that the Python GObject library can find it.
