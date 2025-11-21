From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/espanso: service requires restart after login
Date: Fri, 21 Nov 2025 15:32:59 +0000
Message-ID: <463578.c3563525561@nixpkgs.nixlore.dev>
In-Reply-To: <463578@nixpkgs.nixlore.dev>
References: <463578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463578#issuecomment-3563525561
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The behavior in sway is actually much more weird and interesting than I had recognized.

The video below shows it's actually working in *every other* Wayland window (in this case Alacritty) that pops up.

https://github.com/user-attachments/assets/b98b8ab0-851d-4ed2-a045-2c0fb233a82a

This one shows the same behavior with anyrun:

https://github.com/user-attachments/assets/d3a4e057-9f86-4666-bd5b-d63b8f0b58b0

Very bizarre, likely an upstream issue would be my guess (I'll start an issue there).

Regardless, the associated PR should fix issues in most cases outside of sway.
