From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emissary: init at 0.3.0
Date: Mon, 19 Jan 2026 08:39:44 +0000
Message-ID: <479114.c3767110568@nixpkgs.nixlore.dev>
In-Reply-To: <479114@nixpkgs.nixlore.dev>
References: <479114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479114#issuecomment-3767110568
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First remarks (I'm no expert in rust, so I can't say anything to the package itself):

I) Please squash and reorder your commits, so that there are exactly two:
1.) maintainers
2.) pkg

II) Rename your pkg-commit and the PR according to the guidelines: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions

III) According to the checklist, you have neither built nor tested the package and it does also not adhere to the standards. Please double-check the points of the checklist
