From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Full: obsolete and remove
Date: Fri, 29 Aug 2025 16:10:00 +0000
Message-ID: <433833.c3237547533@nixpkgs.nixlore.dev>
In-Reply-To: <433833@nixpkgs.nixlore.dev>
References: <433833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433833#issuecomment-3237547533
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could also just swap the order: `bluez` does `inherit (bluez-headers) src;`, and `inherit (bluez-headers.meta) platforms …;`.
