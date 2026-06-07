From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/images: use hostPlatform for picking sd-image module
Date: Sun, 07 Jun 2026 08:35:00 +0000
Message-ID: <507043.r4444712725@nixpkgs.nixlore.dev>
In-Reply-To: <507043@nixpkgs.nixlore.dev>
References: <507043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507043#pullrequestreview-4444712725
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps a silly question, but shouldn't this use `hostPlatform` instead? Not that host and target would differ very often for this use case
