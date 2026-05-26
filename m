From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security: warn if wrappers are disabled and wrappers are defined
Date: Tue, 26 May 2026 17:28:48 +0000
Message-ID: <519464.c4546890506@nixpkgs.nixlore.dev>
In-Reply-To: <519464@nixpkgs.nixlore.dev>
References: <519464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519464#issuecomment-4546890506
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the primary concern here is preventing users to unknowingly locking themselves out, why don't you just use `users.allowLoginless` to check?
