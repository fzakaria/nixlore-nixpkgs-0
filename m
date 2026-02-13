From: "llehouerou" <llehouerou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waves: init at 0.1.41
Date: Fri, 13 Feb 2026 17:43:15 +0000
Message-ID: <489484.c3898476803@nixpkgs.nixlore.dev>
In-Reply-To: <489484@nixpkgs.nixlore.dev>
References: <489484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489484#issuecomment-3898476803
X-GitHub-Login: llehouerou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Squashed the commits and updated the PR title as requested.

The `Eval / compare` CI failure is a false negative — it tries to fetch the previous commit ref for comparison, which no longer exists after the force push. A re-run should fix it.
