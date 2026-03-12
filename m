From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud{32,33}: move to pkgs/by-name
Date: Thu, 12 Mar 2026 16:26:33 +0000
Message-ID: <498519.r3938010890@nixpkgs.nixlore.dev>
In-Reply-To: <498519@nixpkgs.nixlore.dev>
References: <498519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498519#pullrequestreview-3938010890
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

DIdn't we have the discussion before? Not very amused this is submited_again_ without comment @onny  .

@NixOS/nixpkgs-ci I'm in particular disappointed that I'm being told repeatedly that by-name is the way to go for everything and whenever it's about versioned attributes, I get the same suggestions as e.g. in https://github.com/NixOS/nixpkgs/pull/481104.

Not only do I question more uses of overrideAttrs in nixpkgs (see https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#overrideattrs-and-overridepythonattrs), I also question the usefulness of having the code cluttered over four directories. That would be needed if the split was done right by also adding nextcloudPackages fwiw.
