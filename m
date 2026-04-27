From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cxx-rs: 1.0.175 -> 1.0.194
Date: Mon, 27 Apr 2026 08:10:42 +0000
Message-ID: <512303.c4325285163@nixpkgs.nixlore.dev>
In-Reply-To: <512303@nixpkgs.nixlore.dev>
References: <512303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512303#issuecomment-4325285163
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream's checkout does not include `Cargo.lock`, which is required by `fetchCargoVendor`. That's why we have to generate one and vendor it.
