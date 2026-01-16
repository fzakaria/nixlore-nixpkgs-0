From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bruno: nixpkgs version looks different compared to downloaded appimage
Date: Fri, 16 Jan 2026 18:28:15 +0000
Message-ID: <479819.c3761281403@nixpkgs.nixlore.dev>
In-Reply-To: <479819@nixpkgs.nixlore.dev>
References: <479819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479819#issuecomment-3761281403
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found 2 more difference: a button to change appearance ("paint icon") and promotion of the paid version.

Source built:

https://github.com/user-attachments/assets/1f0773f4-ed38-4ddd-ba30-05f4f6cadba7

AppImage:

https://github.com/user-attachments/assets/13fbb83b-3564-4d03-834f-83f1c5ed0990

If this all of these differences are intentional by them, we may want to add a `bruno-bin` package into nixpkgs that just wraps the AppImage.
