From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.kdenetwork-filesharing: fix recognizing smbd service
Date: Thu, 18 Jun 2026 08:27:01 +0000
Message-ID: <532772.c4739666071@nixpkgs.nixlore.dev>
In-Reply-To: <532772@nixpkgs.nixlore.dev>
References: <532772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532772#issuecomment-4739666071
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing I don't get is why our service name is different from the expected one. Is it an upstream Samba change? Are we renaming it? I'd rather fix whatever that is instead of adding another downstream patch here.
