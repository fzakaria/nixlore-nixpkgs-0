From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PHP: libxml is acting differently from upstream since PHP 8.4.14
Date: Thu, 04 Dec 2025 17:29:53 +0000
Message-ID: <467537.c3613430234@nixpkgs.nixlore.dev>
In-Reply-To: <467537@nixpkgs.nixlore.dev>
References: <467537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467537#issuecomment-3613430234
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you check the output of `php -i | grep libxml` on a machine that does not have the issue? I am interested in which version of libxml2 php is using... meanwhile I'm trying to build php whith libxml2_13 instead to make a comparison.
