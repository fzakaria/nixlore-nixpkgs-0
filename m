From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Shuffledns: added massdns as a runtime dependency
Date: Fri, 20 Feb 2026 22:15:45 +0000
Message-ID: <492327.c3937414007@nixpkgs.nixlore.dev>
In-Reply-To: <492327@nixpkgs.nixlore.dev>
References: <492327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492327#issuecomment-3937414007
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[makeWrapper](https://nixos.org/manual/nixpkgs/stable/#fun-makeWrapper) should be used to add the dependency to PATH instead of using propagatedBuildInputs.
