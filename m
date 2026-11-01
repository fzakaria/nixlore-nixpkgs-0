From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm_1_12: init at 1.12.0
Date: Sun, 01 Nov 2026 21:30:50 +0000
Message-ID: <581676.c6564166204@nixpkgs.nixlore.dev>
In-Reply-To: <581676@nixpkgs.nixlore.dev>
References: <581676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581676#issuecomment-6564166204
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the updated patch and explanation!

You're welcome

> I must say i'm still not really a fan of patching that functionality into kanidm and i would still really like to drop them. Even if that means a regression in functionality. 🙈 

Not a fan of the patching either. But dropping the functionality may annoy [quite a lot of](https://github.com/search?q=lang%3Anix+%2Fkanidm%2F+%2Fprovision%2F+%2FbasicSecretFile%2F+NOT+path%3Anixos%2Fmodules%2Fservices%2Fsecurity%2Fkanidm.nix&type=code) people (possibly including me 😅).

> Always having to build kanidm twice is a rather painful process and quite annoying. Especially if there is a security issue and you're a bit under time pressure.

Certainly. I know that the patches are extra annoying work. If time is of the essence or it's just too much work, disregard `kanidmWithSecretProvisioning` when updating kanidm and just merge the update directly. I'll care for the provisioning stuff afterwards if necessary.

If I come across a way to enable the functionality without the patches, I'll be the first to drop them.
