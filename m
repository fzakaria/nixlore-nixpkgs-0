From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python3Packages.numpy: fix build
Date: Tue, 06 Oct 2026 09:22:13 +0000
Message-ID: <536047.c6013264866@nixpkgs.nixlore.dev>
In-Reply-To: <536047@nixpkgs.nixlore.dev>
References: <536047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536047#issuecomment-6013264866
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or it might've introduced insufficient laziness.  For example, there was a time when you couldn't query .name and .meta on disabled packages because the disabled checks were too eager/early.
