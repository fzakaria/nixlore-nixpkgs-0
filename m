From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Tue, 11 Aug 2026 15:52:38 +0000
Message-ID: <544393.r4907998169@nixpkgs.nixlore.dev>
In-Reply-To: <544393@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#pullrequestreview-4907998169
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I undrafted and applied suggestions. I also tested the module and it works fine, at least for my use case.

Thanks! It's mostly working out-of-the-box now, but input from the virtual gamepad overlay is still broken in this PR when it was working in my module, so something must still be off?

Tested:
* Basic functionality: works
* Virtual keyboard: works
* Keyboard/mouse hotplug: works
* vkcube: loads moonshine layer
* Super Meat Boy (directly): works
* Tunic (via umu-launcher): works
* Gamepad overlay: **doesn't work**
