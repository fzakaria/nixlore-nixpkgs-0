From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple-sdk: drop `FamilyDisplayName`
Date: Fri, 16 Jan 2026 02:20:28 +0000
Message-ID: <465669.c3757799467@nixpkgs.nixlore.dev>
In-Reply-To: <465669@nixpkgs.nixlore.dev>
References: <465669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465669#issuecomment-3757799467
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some issues with `xcrun` in impure environments. See https://github.com/NixOS/nixpkgs/issues/376958. Another fix is to install Git from nixpkgs.
