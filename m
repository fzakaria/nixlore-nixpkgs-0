From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bootspec: honor boot.kernel.enable
Date: Thu, 11 Jun 2026 14:23:29 +0000
Message-ID: <530717.c4681584756@nixpkgs.nixlore.dev>
In-Reply-To: <530717@nixpkgs.nixlore.dev>
References: <530717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530717#issuecomment-4681584756
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the conditional should just be `kernel.enable || initrd.enable` then?
