From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/man-db: trigger mandb generation by multi-user.target
Date: Sun, 01 Mar 2026 15:45:51 +0000
Message-ID: <495430.c3980323824@nixpkgs.nixlore.dev>
In-Reply-To: <495430@nixpkgs.nixlore.dev>
References: <495430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495430#issuecomment-3980323824
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought it was just an alias for multi-user.target, but apparently it behaves differently.
systemd itself [recommeds](https://github.com/systemd/systemd/pull/34606) against it.
