From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-pam: disable audit when cross-compiling from darwin
Date: Sun, 31 Aug 2025 15:33:50 +0000
Message-ID: <438635.c3240226240@nixpkgs.nixlore.dev>
In-Reply-To: <438635@nixpkgs.nixlore.dev>
References: <438635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438635#issuecomment-3240226240
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went and built pam cross on darwin, builds fine. Not sure how *useful* it is if you can't build systemd either (might have to adjust the audit flag for systemd and dbus too), but thats beyond scope for this PR. Feel free to open a similar PR against systemd if you want.
