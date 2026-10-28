From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: nextcloud-setup fails when in maintenance mode
Date: Wed, 28 Oct 2026 10:44:22 +0000
Message-ID: <579589.c6466925245@nixpkgs.nixlore.dev>
In-Reply-To: <579589@nixpkgs.nixlore.dev>
References: <579589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579589#issuecomment-6466925245
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, upgrade and Nextcloud didn't leave maintenance mode. Restart of nextcloud-setup failed as a result, correct?

@provokateurin do you see the chance for any cases where an active maintenance mode + running nextcloud-setup.service might cause damage? Depending on that the answer is either "better error message" or "don't try to enter maintenance mode again".
