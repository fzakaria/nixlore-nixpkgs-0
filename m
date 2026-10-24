From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: remove check for vendorSha256
Date: Sat, 24 Oct 2026 02:01:05 +0000
Message-ID: <578103.r5636320467@nixpkgs.nixlore.dev>
In-Reply-To: <578103@nixpkgs.nixlore.dev>
References: <578103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578103#pullrequestreview-5636320467
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Unfortunately there still seems to be [quite a few uses](https://github.com/search?q=%28vendorSha256+AND+buildGoModule%29+lang%3Anix&type=code) out of tree, but I can't imagine leaving this longer will significantly improve that.

Reviewed-by: GraysonTinker <GraysonTinker@users.noreply.github.com>
