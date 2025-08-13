From: "hgl" <hgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: clean up withPlugins logic and support replacement
Date: Wed, 13 Aug 2025 00:48:24 +0000
Message-ID: <433072.r3113045442@nixpkgs.nixlore.dev>
In-Reply-To: <433072@nixpkgs.nixlore.dev>
References: <433072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433072#pullrequestreview-3113045442
X-GitHub-Login: hgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some nitpicking. Otherwise looks good.

I do have a question. How are users supposed to pass in `doInstallCheck`? Is it by using `pkgs.callPackage` along with `modulePath` to find the location of this file? If so, am I  wrong to think it's a lesser known pattern than `overrideAttrs`?
