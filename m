From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-comp: add xrdb to PATH
Date: Mon, 21 Sep 2026 10:13:34 +0000
Message-ID: <565236.c5758836493@nixpkgs.nixlore.dev>
In-Reply-To: <565236@nixpkgs.nixlore.dev>
References: <565236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565236#issuecomment-5758836493
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch! Could you instead add a `withXWayland` flag (defaulting to true) and add xrdb when XWayland is enabled? This means that you'll also need to modify the module.
