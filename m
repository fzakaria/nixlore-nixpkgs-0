From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: nextcloud-setup fails when in maintenance mode
Date: Wed, 28 Oct 2026 16:30:50 +0000
Message-ID: <579589.c6474675166@nixpkgs.nixlore.dev>
In-Reply-To: <579589@nixpkgs.nixlore.dev>
References: <579589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579589#issuecomment-6474675166
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we should give a custom error message that is explicit about our intend (a la "you enabled maintenance mode -> we're not touching it until you're done").
