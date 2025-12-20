From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencascade-occt: move 404-ing src to github
Date: Sat, 20 Dec 2025 20:55:51 +0000
Message-ID: <472228.c3678110089@nixpkgs.nixlore.dev>
In-Reply-To: <472228@nixpkgs.nixlore.dev>
References: <472228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472228#issuecomment-3678110089
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Too many badly maintained packages (e.g. prusaslicer) pin opencascade_7_6, while debian-14/archlinux has the updated opencascade_7_9. They maintain their own patches to fix build of prusaclicer with system opencascade.
