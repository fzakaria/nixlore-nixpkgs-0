From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dnsvizor: uses pkgsStatic
Date: Wed, 18 Nov 2026 22:03:52 +0000
Message-ID: <590100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590100
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stepbrobd @eljamm @ethancedwards8 @phanirithvij @Prince213

Could you please rework dnsvizor to not use pkgsStatic? `gmp` has a `withStatic` config option avaliable. I didn't look to closely at this, but this is usually wrong due to libc linking. 

Also using pkgsCross on the Hydra eval path is not very good due to needing to make a new nixpkgs instance, slowing down eval for everyone. This is the last package I've seen that needs this to be fixed. Thanks.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/590100
