From: "goffrie" <goffrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] oo7: 0.6.0 -> 0.7.1, and fix associated fallout
Date: Sat, 07 Nov 2026 03:31:43 +0000
Message-ID: <584231.c6701685291@nixpkgs.nixlore.dev>
In-Reply-To: <584231@nixpkgs.nixlore.dev>
References: <584231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584231#issuecomment-6701685291
X-GitHub-Login: goffrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, I already did the rewrite. Technically things still build with only the version bump (+ `pam` in buildInputs). The oo7-daemon-login thing fixes keyring unlock on login, and the dbus thing is just a cleanup.
