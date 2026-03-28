From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] edmarketconnector: add addonLibs
Date: Sat, 28 Mar 2026 13:00:08 +0000
Message-ID: <497541.c4148037576@nixpkgs.nixlore.dev>
In-Reply-To: <497541@nixpkgs.nixlore.dev>
References: <497541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497541#issuecomment-4148037576
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@libewa No, i dont think so. Since its defined within the "let in" statement it cant be overridden using a override method on the package. You would have to override the installPhase and copy paste everything but then switch the line out where it uses pythonEnv for something that uses your own. 
Its messy and not very additive, which means it can easily break if upstream changes their ways. 

Im home again, not busy with anything specific for a while, so im gonna look into packaging the plugins, and if that seems like a lot of effort, im just gonna add their dependencies to the package with a little comment explaining that they are for common plugins.
