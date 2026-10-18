From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] okular: add mobile version
Date: Sun, 18 Oct 2026 07:10:27 +0000
Message-ID: <575303.c6246988187@nixpkgs.nixlore.dev>
In-Reply-To: <575303@nixpkgs.nixlore.dev>
References: <575303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575303#issuecomment-6246988187
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two reasons:
1. Not everyone will want to have both versions in their system, and majority of users will never need mobile version. I checked it - only plasma mobile has list of apps to hide, so it shows only one okular in the apps list. Here how it would look like on desktop:

https://github.com/user-attachments/assets/4ed03d8f-b0fb-4033-92f4-5414bac3422c

Also, you would see both versions in e.g. phosh. I don't see any practical reason to have them both in a real system.

2. MIME lookup will see both okulars (their desktop files), and it will always prefer desktop version over mobile. So on the phone you would need to override it in ~/.config/mimeapps.list to open files using mobile version.
