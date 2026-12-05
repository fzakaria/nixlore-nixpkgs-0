From: "loynoir" <loynoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/security-ca-rollover
Date: Sat, 05 Dec 2026 14:13:46 +0000
Message-ID: <597847.c7439396560@nixpkgs.nixlore.dev>
In-Reply-To: <597847@nixpkgs.nixlore.dev>
References: <597847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597847#issuecomment-7439396560
X-GitHub-Login: loynoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not update the system and switch to the latest (up-to-date) generation?

1. The fact that `A@t₁ + B@t₁ + ... + Z@t₁` works perfectly does not guarantee that `A@t₂ + B@t₂ + ... + Z@t₂` will.

2. If `CA@t₁ + A@t₁ + B@t₁ + ... + Z@t₁` is perfect, then I think `CA@t₂ + A@t₁ + B@t₁ + ... + Z@t₁` would also be fine.

Also:

3. Pull updates presuppose that I know a vulnerability has occurred, but I may not be as well-informed as security experts.

4. If I don't know, I'm just mechanically updating the system every day, generating one generation per day, which feels burdensome. But if it's only rolling the CA within NixOS, that feels manageable to me.

5. Rolling only the CA requires no manual intervention, whereas rolling the entire system cannot be guaranteed to be intervention-free.

6. The CA is critically important—it is a foundational component and must not fail. If obstacles arise, CA security should be given priorit.
