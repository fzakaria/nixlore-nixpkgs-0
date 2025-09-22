From: "auscyber" <auscyber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karabiner-elements: fix notarisation
Date: Mon, 22 Sep 2025 13:44:04 +0000
Message-ID: <444622.c3319134148@nixpkgs.nixlore.dev>
In-Reply-To: <444622@nixpkgs.nixlore.dev>
References: <444622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444622#issuecomment-3319134148
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in the driver especially,
https://github.com/user-attachments/assets/f7a880d6-77c0-47b1-bc98-d023c4abe366
there is still the embedding provision profile, and the weird extra which the find is looking for, needs to be removed to maintain notarization and codesignature which it is in this pr
