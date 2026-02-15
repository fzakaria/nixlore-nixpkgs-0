From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aonsoku: 0.9.1 -> 0.10.2
Date: Sun, 15 Feb 2026 14:58:02 +0000
Message-ID: <473896.c3904620407@nixpkgs.nixlore.dev>
In-Reply-To: <473896@nixpkgs.nixlore.dev>
References: <473896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473896#issuecomment-3904620407
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, yes.

Launchers show the icon correctly:
https://github.com/user-attachments/assets/1b9c0a07-35cd-45f8-9c9c-363539b8c48e

However, when running the app, there is no icon in e.g. the dock (this is niri with noctalia, but Gnome behaves the same way, except the icon is the "blue gear" fallback instead):
https://github.com/user-attachments/assets/32231552-8279-4170-9ee5-8dd9db6d0a50

I think what `hyprctl` reports as class is indeed the app id (this is `niri msg windows`):
https://github.com/user-attachments/assets/1994d752-636a-41fb-8235-6446a46f4f16

For comparison, this is the pre-electron version that's currently in 25.11:
https://github.com/user-attachments/assets/acda304c-60c3-4694-b001-eb8b62946fd2
https://github.com/user-attachments/assets/0acff556-b217-4cd1-bd1b-2f7c4de1e727

As an additional data point, other electron apps have proper app id:
https://github.com/user-attachments/assets/bbd7c6fb-8681-4927-8942-74ca6f37f630

https://github.com/user-attachments/assets/9a94c99b-b5a5-44ce-b1f9-756fb81bd9dd
