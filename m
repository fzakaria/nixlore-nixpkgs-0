From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: use Markers systemd unit property
Date: Fri, 19 Sep 2025 01:40:52 +0000
Message-ID: <439222.c3310192688@nixpkgs.nixlore.dev>
In-Reply-To: <439222@nixpkgs.nixlore.dev>
References: <439222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439222#issuecomment-3310192688
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be fine implementing that here, though it does feel like a pretty large behavioral change. Would we feel better moving forward with this change as-is, then assuming it goes well, adopting more services into a restart rather than stop-and-start by checking for `ExecStop*` fields?
