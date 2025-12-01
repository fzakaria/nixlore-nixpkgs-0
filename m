From: "acaloiaro" <acaloiaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: fix MacOS app bundle to register qutebrowser as browser
Date: Mon, 01 Dec 2025 15:04:24 +0000
Message-ID: <466480.c3597050752@nixpkgs.nixlore.dev>
In-Reply-To: <466480@nixpkgs.nixlore.dev>
References: <466480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466480#issuecomment-3597050752
X-GitHub-Login: acaloiaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj It probably makes the most sense for this functionality to live in the setup hook. But I don't think it would be in the form of this script. It appears that setup hooks must be bash. 

This script is something I've been using in an overlay, so I figured I'd share it here. Since it feels like this plist patching functionality would be more sensible in the setup hook, feel free to close those PR.
