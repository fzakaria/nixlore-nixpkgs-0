From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/linyaps: containers fail to start after a system update (ll-box mkdirat EACCES into cached overlay lowerdir)
Date: Thu, 10 Sep 2026 12:15:37 +0000
Message-ID: <561856.c5618519746@nixpkgs.nixlore.dev>
In-Reply-To: <561856@nixpkgs.nixlore.dev>
References: <561856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561856#issuecomment-5618519746
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the feedback. I’ve reported this issue to the Linglong developers. As a temporary workaround, you can first delete `
/var/lib/linglong/cache`.
