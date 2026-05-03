From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tdarr: add missing options, fix major propagation bug
Date: Sun, 03 May 2026 04:27:14 +0000
Message-ID: <506201.c4365385098@nixpkgs.nixlore.dev>
In-Reply-To: <506201@nixpkgs.nixlore.dev>
References: <506201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506201#issuecomment-4365385098
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Again, sorry for the really long wait @Peronia 

This should now properly run the script. Along with that I added a new option for adding library paths into the service's read-write paths. I was running into the issue of having to overwrite all the services and including the various paths in the readwrite paths. So this should be a one stop fix for that.
