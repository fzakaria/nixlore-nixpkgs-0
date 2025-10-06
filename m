From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homer: 25.08.1 -> 25.09.1 & simplify patching
Date: Mon, 06 Oct 2025 09:28:13 +0000
Message-ID: <448954.r3303568955@nixpkgs.nixlore.dev>
In-Reply-To: <448954@nixpkgs.nixlore.dev>
References: <448954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448954#pullrequestreview-3303568955
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good.
Also, nice compatification of the patching!

Just one (definitely non-blocking) comment:
In the output, we also ship:
- `assets/additional-page.yml.dist`
- `assets/config-demo.yml.dist`
- `assets/config.yml.dist`
- `assets/custom.css.sample`

We could probably drop these files from the output, as they are just sample files and not really required for anything.

Reviewed-by: christoph-heiss <christoph-heiss@users.noreply.github.com>
