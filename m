From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dbus: fix build on Darwin
Date: Tue, 27 Jan 2026 16:32:11 +0000
Message-ID: <484428.c3806196263@nixpkgs.nixlore.dev>
In-Reply-To: <484428@nixpkgs.nixlore.dev>
References: <484428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484428#issuecomment-3806196263
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Defining the unit paths was causing dbus to pull in systemd even on platforms where it’s not supported (such as Darwin).

Can you elaborate?
