From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python3Packages.numpy: fix build
Date: Tue, 06 Oct 2026 09:15:25 +0000
Message-ID: <536047.c6013156405@nixpkgs.nixlore.dev>
In-Reply-To: <536047@nixpkgs.nixlore.dev>
References: <536047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536047#issuecomment-6013156405
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Numpy 1.x is disabled for 3.13 and newer, so working on disabled/unsupportedPythonInterpreter apparently removed the disable condition.
