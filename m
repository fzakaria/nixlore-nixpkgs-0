From: "langsjo" <langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/images: use hostPlatform for picking sd-image module
Date: Thu, 11 Jun 2026 14:40:01 +0000
Message-ID: <507043.c4681744485@nixpkgs.nixlore.dev>
In-Reply-To: <507043@nixpkgs.nixlore.dev>
References: <507043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507043#issuecomment-4681744485
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps a silly question, but shouldn't this use `hostPlatform` instead? Not that host and target would differ very often for this use case

You are very correct. Changed it
