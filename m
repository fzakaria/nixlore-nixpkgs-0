From: "chemonke" <chemonke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sabnzbd: 5.1.2 in master breaks due to missing Python library hachoir
Date: Fri, 28 Aug 2026 20:25:04 +0000
Message-ID: <557457.c5457400141@nixpkgs.nixlore.dev>
In-Reply-To: <557457@nixpkgs.nixlore.dev>
References: <557457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557457#issuecomment-5457400141
X-GitHub-Login: chemonke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can get it to start without errors by adding hachoir to the deps and using rarfile 4.5. The version bump for rarfile 4.2 -> 4.5 is pending here https://github.com/NixOS/nixpkgs/pull/542486
