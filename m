From: "karantan" <karantan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 25.05 allows max 100 users
Date: Thu, 16 Oct 2025 07:23:38 +0000
Message-ID: <437870.c3409537241@nixpkgs.nixlore.dev>
In-Reply-To: <437870@nixpkgs.nixlore.dev>
References: <437870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437870#issuecomment-3409537241
X-GitHub-Login: karantan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The solution is to create an override of the nixos/modules/config/update-users-groups.pl module (see PR links above) or by using https://github.com/nikstur/userborn.

Closing this issue due to a lack of interest in resolving it in the main repository.
