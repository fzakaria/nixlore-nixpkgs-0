From: "misogihagi" <misogihagi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghasec: init at 0.15.0
Date: Sat, 13 Jun 2026 02:19:08 +0000
Message-ID: <515502.rc3407183427@nixpkgs.nixlore.dev>
In-Reply-To: <515502.rc3231694428@nixpkgs.nixlore.dev>
References: <515502@nixpkgs.nixlore.dev> <515502.rc3231694428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515502#discussion_r3407183427
X-GitHub-Login: misogihagi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -18603,7 +18592,7 @@
>      github = "msgilligan";
>      githubId = 61612;
>      name = "Sean Gilligan";
> -    keys = [ { fingerprint = "3B66 ACFA D10F 02AA B1D5  2CB1 8DD0 D81D 7D1F C61A"; } ];
> +    keys = [ { fingerprint = "3B66 ACFA D10F 02AA B1D5  2CB1 8DD0 D81D 7D1F C61A"; } ];

Thank you for pointing that out!
I'm honestly not sure how npsp got in there either. I've gone ahead and undone it. Thanks for catching that!
