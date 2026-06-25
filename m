From: "inomish" <inomish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wails3: init at 3.0.0-alpha2.106
Date: Thu, 25 Jun 2026 12:01:02 +0000
Message-ID: <528511.c4798979755@nixpkgs.nixlore.dev>
In-Reply-To: <528511@nixpkgs.nixlore.dev>
References: <528511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528511#issuecomment-4798979755
X-GitHub-Login: inomish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a concrete reason why we need an alpha version?

This isn't just the alpha branch of wails, it's the next version, think of it like python312 and python313. Multiple versions are supported. For now this software is still in alpha. But in the future this will become the main version and wails v2 support won't be dropped the second v3 releases either I imagine. Wails themselves call both v2 and v3 "active versions". And you can't really change the version easily with overrideAttrs either. For now this derivation can be used by early adopters. But in the future it will become the main version, alongside the v2 version which can be used by projects that didn't adopt v3 yet.
