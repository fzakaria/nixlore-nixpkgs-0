From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: distrobox: `distrobox create` behaves differently from `distrobox-create`
Date: Mon, 26 Jan 2026 20:45:32 +0000
Message-ID: <478154.c3801674455@nixpkgs.nixlore.dev>
In-Reply-To: <478154@nixpkgs.nixlore.dev>
References: <478154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478154#issuecomment-3801674455
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit this bug. `$0` issues when wrapping scripts are an ancient problem (https://github.com/NixOS/nixpkgs/issues/150841) with no proper or elegant solution. So, whatever works is fine. I think we should just patch the original script with path injection logic without wrapping it.
EDIT: special wrapping could also work
