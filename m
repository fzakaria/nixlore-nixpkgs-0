From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: faugus-launcher: Cannot run /sbin/ldconfig
Date: Sun, 01 Feb 2026 18:23:06 +0000
Message-ID: <485863.c3831695226@nixpkgs.nixlore.dev>
In-Reply-To: <485863@nixpkgs.nixlore.dev>
References: <485863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485863#issuecomment-3831695226
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Figured out the issue I was having (using `nix-build` is not sufficient to import the python libraries now for some reason). The error you are seeing is related to Proton and does not seem necessary to run Windows applications. The instructions at that point says to login and close out of Battle.net to continue which I think you figured out. Will close this out.
