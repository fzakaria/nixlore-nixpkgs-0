From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/nixos-render-docs: add xhtml unit test
Date: Tue, 04 Aug 2026 08:34:03 +0000
Message-ID: <549056.c5176537016@nixpkgs.nixlore.dev>
In-Reply-To: <549056@nixpkgs.nixlore.dev>
References: <549056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549056#issuecomment-5176537016
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@HeitorAugustoLN Seems there was another regression with xhtml introduced in the meantime (https://github.com/NixOS/nixpkgs/pull/542596) 

This PR should fix it and adds a test using xhtml parser to ensure it stays stable.
