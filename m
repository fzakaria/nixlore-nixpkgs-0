From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.testresources: drop unused pbr dependency
Date: Thu, 29 Oct 2026 08:04:09 +0000
Message-ID: <580384.c6491327986@nixpkgs.nixlore.dev>
In-Reply-To: <580384@nixpkgs.nixlore.dev>
References: <580384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580384#issuecomment-6491327986
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failures are unrelated to this change:

- `silver-platter`: already failing on Hydra.
- `canaille`: already failing on Hydra.
- For darwin: most failures come from `keystoneauth1` and `python314Packages.ldappool`, not related to this PR.
