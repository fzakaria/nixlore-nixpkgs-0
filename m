From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shinestacker: init at 1.16.2
Date: Mon, 31 Aug 2026 12:46:24 +0000
Message-ID: <498415.rc3894568763@nixpkgs.nixlore.dev>
In-Reply-To: <498415.rc3888068730@nixpkgs.nixlore.dev>
References: <498415@nixpkgs.nixlore.dev> <498415.rc3888068730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498415#discussion_r3894568763
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdstags b/pkgs/development/python-modules/pdstags
> @@ -0,0 +1,48 @@
> +{

djacu is right, you add the file once with an extension next to the directory. That will also probably break on some systems.
