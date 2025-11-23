From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs30-small: init at 30.2
Date: Sun, 23 Nov 2025 17:13:27 +0000
Message-ID: <460970.c3568164279@nixpkgs.nixlore.dev>
In-Reply-To: <460970@nixpkgs.nixlore.dev>
References: <460970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460970#issuecomment-3568164279
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it really doesn't meet the new package requirement, then I'm fine with just keeping this idea out-of-tree. 

> These align with the [ban of overrideAttrs in new code](https://github.com/NixOS/nixpkgs/blob/f4fcd1be6c1c695a2c2933e1483f3f44ac773393/pkgs/README.md?plain=1#L525-L540).

Slight correction, `overrideAttrs` is not banned (restricted outright) in-tree, it is discouraged as there are numerous caveats to its use, but I agree now that `overrideAttrs` wasn't a good approach.
