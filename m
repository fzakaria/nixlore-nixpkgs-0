From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome: enable ibus to fix keyboard handling
Date: Wed, 07 Jan 2026 00:18:39 +0000
Message-ID: <473607.c3716816503@nixpkgs.nixlore.dev>
In-Reply-To: <473607@nixpkgs.nixlore.dev>
References: <473607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473607#issuecomment-3716816503
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the mobile linux work I was doing and left me wondering why the keyboard in phosh won't pop up when I click on text fields (stevia/squeekboard), the solution was to set `i18n.inputMethod.enable = false` as it was before this PR.
