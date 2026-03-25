From: "Allan-Dinakaran" <Allan-Dinakaran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maddy: 0.8.2 -> 0.9.2
Date: Wed, 25 Mar 2026 15:34:33 +0000
Message-ID: <503383.c4127579583@nixpkgs.nixlore.dev>
In-Reply-To: <503383@nixpkgs.nixlore.dev>
References: <503383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503383#issuecomment-4127579583
X-GitHub-Login: Allan-Dinakaran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I have tested on x86_64-linux:

- Build succeeded using nix build
- Binary runs correctly
- Verified version using `maddy version` (0.9.0)

No issues observed during basic CLI testing.But, running **requires a valid configuration file**. Without it, maddy defaults to system paths (e.g., /var/lib/maddy or /etc/maddy/maddy.conf), which may lead to **permission** or **missing config issues** during local testing.
