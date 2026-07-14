From: "dontlookherepls" <dontlookherepls@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/steam: cursor theme is not passed through to steam
Date: Tue, 14 Jul 2026 11:20:59 +0000
Message-ID: <437281.c4968587495@nixpkgs.nixlore.dev>
In-Reply-To: <437281@nixpkgs.nixlore.dev>
References: <437281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437281#issuecomment-4968587495
X-GitHub-Login: dontlookherepls
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so... the problem was me. I've simply removed steam from `environment.systemPackages` et voilà, now the cursor theme is fixed. I wonder how many packages I've installed wrongly 🤦. Sorry for the total waste of time; your original fix is right. Maybe my mistake can help other people...
