From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/komga: Fails to resolve DNS inside service
Date: Fri, 17 Oct 2025 14:00:31 +0000
Message-ID: <452799.c3415739259@nixpkgs.nixlore.dev>
In-Reply-To: <452799@nixpkgs.nixlore.dev>
References: <452799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452799#issuecomment-3415739259
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh yeah that was fixed in unstable in https://github.com/NixOS/nixpkgs/pull/429206 had totally forgotten about that. `mkForce` until you use the next release or using the unstable module’s service file will fix it. I’m guessing you’re setting the package manually from unstable on the 25.05 module?

—edit 

> I am looking at Github and that says all.

Just in case you missed it, you’re running 25.05 so you don’t want to look at the `master` branch instead you want probably nixos-25.05 (or whatever your current build is based off of)
