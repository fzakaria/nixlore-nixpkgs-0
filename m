From: "ElrohirGT" <ElrohirGT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.openeo: init at 0.43.0
Date: Sun, 10 Aug 2025 02:15:21 +0000
Message-ID: <432186.c3172305142@nixpkgs.nixlore.dev>
In-Reply-To: <432186@nixpkgs.nixlore.dev>
References: <432186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432186#issuecomment-3172305142
X-GitHub-Login: ElrohirGT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> add `disabled = pythonAtLeast "3.13";`

This package should only be available to 3.12 python, maybe 3.10 but some dependencies would need to change most likely. How can I define it to only be available for 3.12?

If i'm not mistaken your suggestion would make it available for 3.13 and higher which is not correct.
