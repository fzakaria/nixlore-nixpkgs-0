From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garage-ui: init at 0.14.0
Date: Wed, 02 Dec 2026 23:28:50 +0000
Message-ID: <580190.c7362050359@nixpkgs.nixlore.dev>
In-Reply-To: <580190@nixpkgs.nixlore.dev>
References: <580190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580190#issuecomment-7362050359
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this since I moved to Garage's built-in web admin and won't maintain garage-ui. As flokli noted, the official admin covers what I needed, so without a user behind it here it's better not to add it to nixpkgs. Thanks @tioan for testing and comparing—feel free to open a PR from this branch as maintainer if you want it in nixpkgs (just note its bucket pages will likely break on Garage v3 until upstream adapts).
