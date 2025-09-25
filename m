From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostty: limit the amount of build cores
Date: Thu, 25 Sep 2025 15:34:30 +0000
Message-ID: <446056.c3334754999@nixpkgs.nixlore.dev>
In-Reply-To: <446056@nixpkgs.nixlore.dev>
References: <446056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446056#issuecomment-3334754999
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just opened #446063 to add support for using `--cores`. However I can't test build ghostty because the zig version it uses crashes due to me running with a 64k page size. If it was using 0.14, I could test it. I was at least able to verify it is using the flag now.
