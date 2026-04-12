From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita: 6.0.0 crashes with `Settings schema 'org.gtk.Settings.FileChooser' is not installed`
Date: Sun, 12 Apr 2026 20:39:55 +0000
Message-ID: <509315.c4232704442@nixpkgs.nixlore.dev>
In-Reply-To: <509315@nixpkgs.nixlore.dev>
References: <509315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509315#issuecomment-4232704442
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you on Wayland? Which compositor are you using? This could happen if you don't have proper xdg-portal that provide file choose functionality. You could also check if this also happens in other program
