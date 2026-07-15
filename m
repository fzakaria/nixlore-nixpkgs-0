From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-26.05] wordpress: add new release, drop unmaintained version, upgrade packages
Date: Wed, 15 Jul 2026 20:47:33 +0000
Message-ID: <539351.c4985134573@nixpkgs.nixlore.dev>
In-Reply-To: <539351@nixpkgs.nixlore.dev>
References: <539351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539351#issuecomment-4985134573
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The updated plugins aren't necessarily compatible with WP<7.0, but I guess these (plugin) versions are from around release time of Wordpress 7.0, therefore guessing that they don't already use new 7.0 features is fine I guess. So I should:

- Commit something along the lines of "wordpress_7_0: init at 7.0" (same as the first commit except for the update of default version
- Cherry-pick:
  - **wordpressPackages: update plugins and themes**
  - **wordpress_*: modernize**
  - **wordpress_*: add bartoostveen as a maintainer**
