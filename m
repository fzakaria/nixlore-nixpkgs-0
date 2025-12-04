From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: r2modman: hide "update available" banner
Date: Thu, 04 Dec 2025 11:33:15 +0000
Message-ID: <467682.c3611715008@nixpkgs.nixlore.dev>
In-Reply-To: <467682@nixpkgs.nixlore.dev>
References: <467682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467682#issuecomment-3611715008
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be better to set the referenced `portableUpdateAvailable` variable instead, in case it is used in more than one place.
