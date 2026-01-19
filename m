From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: move qmodule.pri to $dev too
Date: Mon, 19 Jan 2026 08:47:14 +0000
Message-ID: <481338.c3767138142@nixpkgs.nixlore.dev>
In-Reply-To: <481338@nixpkgs.nixlore.dev>
References: <481338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481338#issuecomment-3767138142
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qmake the build tool is what consumes these .pri files, and it likely needs to be patched to look in $dev.
