From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: Write all pam.d config in a single derivation
Date: Fri, 29 May 2026 00:52:03 +0000
Message-ID: <525102.c4569510979@nixpkgs.nixlore.dev>
In-Reply-To: <525102@nixpkgs.nixlore.dev>
References: <525102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525102#issuecomment-4569510979
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What evidence do we have that using `environment.etc` for PAM is causing a significant performance problem? This change reduces readability and adds complexity to an already complex module, so I think it should be well justified.
