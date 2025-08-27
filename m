From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/iso-image: Implement the "Ventoy Compatible" protocol
Date: Wed, 27 Aug 2025 06:45:33 +0000
Message-ID: <435753.c3226965558@nixpkgs.nixlore.dev>
In-Reply-To: <435753@nixpkgs.nixlore.dev>
References: <435753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435753#issuecomment-3226965558
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should also mention that, aside from users *expecting* Ventoy to work, there's also just an awful lot that *want* it to work. So there's a fairly significant usability gain for supporting it properly, considering that the alternative is detecting Ventoy and erroring out to tell them it's not supported.
