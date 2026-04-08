From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Wed, 08 Apr 2026 16:21:26 +0000
Message-ID: <507754.c4207777444@nixpkgs.nixlore.dev>
In-Reply-To: <507754@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#issuecomment-4207777444
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And I've gone DEEP on the issue with Darwin, it doesn't have a typical Rust main entrypoint, so it's a stub of a stub. (50kibs) I also figured it was something to do with cargo-tauri, but I have no idea who to contact about it, and it obviously works for the production releases, so I'm hoping we can contact whoever does that for the main Handy distribution? 

Don't know why CI is failing now because it builds on my machine :(
