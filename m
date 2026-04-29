From: "Anseryde" <Anseryde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita: font selection menu in krita text tool menu not working
Date: Wed, 29 Apr 2026 07:38:07 +0000
Message-ID: <513984.c4341743334@nixpkgs.nixlore.dev>
In-Reply-To: <513984@nixpkgs.nixlore.dev>
References: <513984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513984#issuecomment-4341743334
X-GitHub-Login: Anseryde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

KDE Plasma Wayland, Krita 6 latest git version using package override and src fetchGit

All of the appimage and flatpak versions with the new text tool allow me to use the font select normally, and show fonts to choose, but the nix version doesn't

I want to use the nix package because it allows me to add python dependencies for certain plugins which doesn't work for the appimage and flatpak versions, specifically the brushsfx plugin, which I got to work

I've already tried reverting to the non-unwrapped and uncustomised nix package krita version to resolve this issue before

In the font menu window the list of fonts doesn't show for me, as in the dropdown just doesn't drop down when clicked at all

other menus work fine

https://github.com/user-attachments/assets/71add488-a8df-45f6-a070-ffc6f7bb40be
