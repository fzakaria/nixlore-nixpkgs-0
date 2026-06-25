From: "dankmolot" <dankmolot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: compatibility tools missing fonts - displays missing character squares
Date: Thu, 25 Jun 2026 12:35:05 +0000
Message-ID: <527373.c4799265911@nixpkgs.nixlore.dev>
In-Reply-To: <527373@nixpkgs.nixlore.dev>
References: <527373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527373#issuecomment-4799265911
X-GitHub-Login: dankmolot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does running `fc-cache -fr` command fix the issue? Helped me with Flatseal after I ran `flatpak --user run --command=fc-cache com.github.tchx84.Flatseal -fr`
