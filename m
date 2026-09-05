From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forte: init at 1.1.0
Date: Sat, 05 Sep 2026 19:28:22 +0000
Message-ID: <559180.c5554242004@nixpkgs.nixlore.dev>
In-Reply-To: <559180@nixpkgs.nixlore.dev>
References: <559180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559180#issuecomment-5554242004
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, all the library path stuff should really be adding to rpath instead, environment variables are bad for this.
