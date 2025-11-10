From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: btop: colour theme resets when older btop is deleted
Date: Mon, 10 Nov 2025 14:08:55 +0000
Message-ID: <460344.c3511896474@nixpkgs.nixlore.dev>
In-Reply-To: <460344@nixpkgs.nixlore.dev>
References: <460344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460344#issuecomment-3511896474
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then, when this store path gets removed and a btop with a different store path is installed, the colour theme will be reset back to the default, due to the configured path no longer existing.

Entirely expected behavior? If you hard code a store path that will get garbage collected, it won't be available and the application will need to fall back to defaults.
