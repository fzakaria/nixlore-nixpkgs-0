From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: stdenv manpages aren't available on devshells
Date: Thu, 27 Nov 2025 19:58:38 +0000
Message-ID: <456879.c3587149399@nixpkgs.nixlore.dev>
In-Reply-To: <456879@nixpkgs.nixlore.dev>
References: <456879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456879#issuecomment-3587149399
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the workaround that I have found is `DEVELOPER_DIR= SDKROOT= man otool`, which is not ideal but probably nicer than your other alternatives
