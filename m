From: "yechielw" <yechielw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burpsuite: 2025.10.1 -> 2025.10
Date: Wed, 05 Nov 2025 09:34:50 +0000
Message-ID: <458767.c3490158049@nixpkgs.nixlore.dev>
In-Reply-To: <458767@nixpkgs.nixlore.dev>
References: <458767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458767#issuecomment-3490158049
X-GitHub-Login: yechielw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is a regression: it downgrades from 2025.10.1 to 2025.10.
The update script currently tracks the Early Adopter channel. Version 2025.10.1 was initially released on Early Adopter but has since moved to the Stable channel, so the script detects 2025.10 as the latest EA release.

If I get some time, I’ll look into adjusting the update script to track the highest version and ignore the release channel.

https://github.com/user-attachments/assets/f17d95e4-9ed3-459f-9b11-3f9ad55bc02d
