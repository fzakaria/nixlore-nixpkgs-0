From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: allow adding new ACME certificates without nginx restart
Date: Wed, 24 Sep 2025 08:58:41 +0000
Message-ID: <445544.c3327303923@nixpkgs.nixlore.dev>
In-Reply-To: <445544@nixpkgs.nixlore.dev>
References: <445544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445544#issuecomment-3327303923
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your review. I agree that we could remove `enableReload`, but I'm not a nginx module maintainer. I think we should not do this here, but in a separate change because of complexity and ease of review.

Reviewing this is also possible in the GitHub UI with these settings:

https://github.com/user-attachments/assets/f9e98f73-5486-43f0-84ac-4651695fa22a
