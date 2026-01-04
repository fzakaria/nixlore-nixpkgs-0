From: "FrandSX" <FrandSX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: plasticscm-client-gui
Date: Sun, 04 Jan 2026 22:08:10 +0000
Message-ID: <476860.c3708469377@nixpkgs.nixlore.dev>
In-Reply-To: <476860@nixpkgs.nixlore.dev>
References: <476860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476860#issuecomment-3708469377
X-GitHub-Login: FrandSX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn’t that be a licensing issue? It’d also obfuscate the origin of the binaries. 
Perhaps overriding the hashes should just be documented for other users of the package unless the hash checking itself can be relaxed. Clearly validating the hashes does not seem to provide any advantage if they change, but the origin of the files does matter.
