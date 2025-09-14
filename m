From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration-ng: Fails to rebuild if system user (PID < 1000) is logged in over SSH
Date: Sun, 14 Sep 2025 19:44:04 +0000
Message-ID: <429884.c3289826320@nixpkgs.nixlore.dev>
In-Reply-To: <429884@nixpkgs.nixlore.dev>
References: <429884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429884#issuecomment-3289826320
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@9p4 can we get some more information? What is the GID supposed to be? Can we get a redacted piece of /etc/passwd for this entry? This works fine for the root user, which has UID and GID of `0`, less than `1000`
