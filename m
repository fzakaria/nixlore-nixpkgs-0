From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli: 1.44.21 -> 1.46.1
Date: Fri, 27 Nov 2026 05:09:26 +0000
Message-ID: <576559.c7210396482@nixpkgs.nixlore.dev>
In-Reply-To: <576559@nixpkgs.nixlore.dev>
References: <576559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576559#issuecomment-7210396482
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! FYI, `awscli` is being deprecated in 26.11 and is scheduled for removal for 27.05 release. AWS CLI v1 entered maintenance mode on July 15, 2026 and reaches end of support in July 15, 2027. See #583585

In the meantime, this PR is needed to fix the build on master and for the 26.11 release, thanks! :)
