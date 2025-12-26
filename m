From: "edwrap" <edwrap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freshrss: 1.27.1 -> 1.28.0
Date: Fri, 26 Dec 2025 12:30:28 +0000
Message-ID: <473921.c3692805701@nixpkgs.nixlore.dev>
In-Reply-To: <473921@nixpkgs.nixlore.dev>
References: <473921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473921#issuecomment-3692805701
X-GitHub-Login: edwrap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going by the release notes, I believe this may be a breaking change for anyone using authType = “none”, like myself. Will likely need to add the UnsafeAutologin extension to continue logging in without a password
