From: "vnghia" <vnghia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: add support for chromium native messaging
Date: Thu, 30 Jul 2026 09:28:45 +0000
Message-ID: <545196.c5129050622@nixpkgs.nixlore.dev>
In-Reply-To: <545196@nixpkgs.nixlore.dev>
References: <545196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545196#issuecomment-5129050622
X-GitHub-Login: vnghia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, native messaing is a way to allow browser extension (KeepassXC browser) talking with program on the host (KeepassXC proxy). Adding this makes the keepassxc extension works correctly on chromium, previous it works only on firefox. You could check the path `/etc/chromium/native-messaging-hosts/` to see several extension package here are doing the same thing.
