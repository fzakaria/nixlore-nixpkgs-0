From: "20Finger-Squared" <20Finger-Squared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dwm: init module
Date: Tue, 03 Mar 2026 10:53:19 +0000
Message-ID: <470575.c3990211130@nixpkgs.nixlore.dev>
In-Reply-To: <470575@nixpkgs.nixlore.dev>
References: <470575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470575#issuecomment-3990211130
X-GitHub-Login: 20Finger-Squared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok after talking with others about this module, people have sugested another way which seems more common within nix. Which is to include the option of a config file instead. 
This would mean it would be simple to maintain.

I have no idea on whether I should continue using the current method, or use a "customRC" config option?
For the time being I have made both an option.
