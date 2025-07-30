From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm: Failed to initialize graphics backend for OpenGL radeonsi renoir
Date: Wed, 30 Jul 2025 14:22:39 +0000
Message-ID: <429618.c3136589109@nixpkgs.nixlore.dev>
In-Reply-To: <429618@nixpkgs.nixlore.dev>
References: <429618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429618#issuecomment-3136589109
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no "right" way to do it, but you need to at least build the new Mesa against your system versions of other libraries if you want any chance of it working.
