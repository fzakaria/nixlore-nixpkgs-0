From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bottles: missing nautilus dependency
Date: Fri, 22 Aug 2025 16:21:27 +0000
Message-ID: <435320.c3214931780@nixpkgs.nixlore.dev>
In-Reply-To: <435320@nixpkgs.nixlore.dev>
References: <435320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435320#issuecomment-3214931780
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is normal then. `xdg-desktop-portal-gnome` needs `nautilus` for the file picker.
You might also want to consider adding `xdg-desktop-portal-gtk` as fallback.

I'm closing this issue since this is not related to `bottles` itself.
