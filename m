From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: satisfactorymodmanager
Date: Sun, 31 Aug 2025 10:44:51 +0000
Message-ID: <437439.c3240040863@nixpkgs.nixlore.dev>
In-Reply-To: <437439@nixpkgs.nixlore.dev>
References: <437439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437439#issuecomment-3240040863
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error occurred in the latest staging merge

For the unstable channel, the build error is somewhere between 20075955deac2583bb12f07151c2df830ef346b4 and 3b9f00d7a7bf68acd4c4abb9d43695afb04e03a5
For stable 25.05 84c26d62ce9e15489c63b83fc44e6eb62705d2c9 and 41d292bfc37309790f70f4c120b79280ce40af16

I'm not sure if running bisect makes any sense. Although it would be for running on changes in the staging branch, but I do not have a powerful enough machine
